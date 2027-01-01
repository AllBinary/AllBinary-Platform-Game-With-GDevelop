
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERSTRINGS_H
        #define ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERSTRINGS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameLayerStrings
            : public virtual Object
             {

    private: static JavaVar<GDGameLayerStrings*>& instance_owner();
    private: static /*final*/JavaFin<GDGameLayerStrings*> instance;

    public: static GDGameLayerStrings* getInstance();


            
    public: GDGameLayerStrings();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDGameLayerStrings(JavaBlank javaBlank);
        
    public: const /*final*/std::string ADD_FORCE_AL = "AddForceUsingPolarCoordinates";

    public: const /*final*/std::string LENGTH = "length: ";

    public: const /*final*/std::string MULTIPLE_TIMES = "Attempting to add to cache more than 1 time: ";

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERSTRINGS_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERSTRINGS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_GDGAMELAYERSTRINGS_H_COMPLETE
        
        #endif
    

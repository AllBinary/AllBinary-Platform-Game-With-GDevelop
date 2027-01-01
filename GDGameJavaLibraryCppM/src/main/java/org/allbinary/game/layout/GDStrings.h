
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2025 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDSTRINGS_H
        #define ORG_ALLBINARY_GAME_LAYOUT_GDSTRINGS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDStrings
            : public virtual Object
             {

    private: static JavaVar<GDStrings*>& instance_owner();
    private: static /*final*/JavaFin<GDStrings*> instance;

    public: static GDStrings* getInstance();


            
    public: GDStrings();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDStrings(JavaBlank javaBlank);
        
    public: const /*final*/std::string CANVAS_NEW = "Canvas is to new to process this action: ";

    public: const /*final*/std::string SCENE_NEW = "Scene is to new to process this action: ";

    public: const /*final*/std::string LONG_RUNNING_WHILE_LOOP = " Long Running While Loop: ";

};

            


        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDSTRINGS_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYOUT_GDSTRINGS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYOUT_GDSTRINGS_H_COMPLETE
        
        #endif
    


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
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUTPROCESSOR_H
        #define ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUTPROCESSOR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/form/GDForm.h") && __has_include("GDForm.h")
#include "GDForm.h"
#else
class GDForm;
#endif
#if !__has_include("org/allbinary/game/layer/form/GDFormInput.h") && __has_include("GDFormInput.h")
#include "GDFormInput.h"
#else
class GDFormInput;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDFormInputProcessor
            : public virtual Object
             {

    private: static JavaVar<GDFormInputProcessor*>& instance_owner();
    private: static /*final*/JavaFin<GDFormInputProcessor*> instance;

    private: static JavaVar<GDForm*>& gdForm_owner();
    public: static /*final*/JavaFin<GDForm*> gdForm;

    public: static GDFormInputProcessor* getInstance();


            
    public: GDFormInputProcessor();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDFormInputProcessor(JavaBlank javaBlank);
        
    public: virtual void append(GDFormInput* gdFormInput);

    public: virtual void open();

    public: virtual void close();

    public: virtual void reset();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUTPROCESSOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUTPROCESSOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_FORM_GDFORMINPUTPROCESSOR_H_COMPLETE
        #if __has_include("org/allbinary/game/layer/form/GDForm.h")
#include "org/allbinary/game/layer/form/GDForm.h"
#endif
#if __has_include("org/allbinary/game/layer/form/GDFormInput.h")
#include "org/allbinary/game/layer/form/GDFormInput.h"
#endif

        #endif
    

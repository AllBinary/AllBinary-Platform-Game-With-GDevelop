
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
        



        #ifndef ORG_MICROEMU_APP_NATIVEBAREMAIN_H
        #define ORG_MICROEMU_APP_NATIVEBAREMAIN_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/microemu/app/BareMain.h") && __has_include("BareMain.h")
#include "BareMain.h"
#else
class BareMain;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class NativeBareMain
            : public virtual Object
             {

    public: static void main(JavaArray<std::string> args);
    public: //array parameters by reference: temporaries


            
    public: NativeBareMain();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit NativeBareMain(JavaBlank javaBlank);
        
};

            


        #endif //ORG_MICROEMU_APP_NATIVEBAREMAIN_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_MICROEMU_APP_NATIVEBAREMAIN_H_COMPLETE)
        #define ORG_MICROEMU_APP_NATIVEBAREMAIN_H_COMPLETE
        #if __has_include("org/microemu/app/BareMain.h")
#include "org/microemu/app/BareMain.h"
#endif

        #endif
    

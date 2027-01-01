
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
        



        #ifndef ORG_MICROEMU_APP_NATIVEBAREMAIN_CPP
        #define ORG_MICROEMU_APP_NATIVEBAREMAIN_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/microemu/app/NativeBareMain.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/microemu/app/BareMain.h")
#include "org/microemu/app/BareMain.h"
#elif __has_include("BareMain.h")
#include "BareMain.h"
#endif


NativeBareMain::NativeBareMain() : NativeBareMain(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto NativeBareMain::javaConstruct() -> void {
        }
        
NativeBareMain::NativeBareMain(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto NativeBareMain::main(JavaArray<std::string> args) -> void{
(JavaTemps(), BareMain::main2(args, "GDGameMIDlet", "/gd_icon.ico", 1280, 720, false, false));
    
}




        #endif //ORG_MICROEMU_APP_NATIVEBAREMAIN_CPP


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
        



        #ifndef ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMEPCCLIENTINFORMATION_CPP
        #define ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMEPCCLIENTINFORMATION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/logic/system/security/licensing/GDGamePCClientInformation.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
#include <org/allbinary/string/CommonSeps.h>

      
#include <org/allbinary/game/canvas/GDGameSoftwareInfo.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/logic/system/security/licensing/AbeClientInformation.h")
#include "org/allbinary/logic/system/security/licensing/AbeClientInformation.h"
#elif __has_include("AbeClientInformation.h")
#include "AbeClientInformation.h"
#endif


GDGamePCClientInformation::GDGamePCClientInformation(JavaBlank javaBlank) : AbeClientInformation(javaBlank) {
            (void) javaBlank;
        }

        auto GDGamePCClientInformation::instance_owner() -> JavaVar<GDGamePCClientInformation*>& { static JavaOnce<JavaVar<GDGamePCClientInformation*>> value; return value.get([](JavaVar<GDGamePCClientInformation*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDGamePCClientInformation>().get())); }); }
/*final*/JavaFin<GDGamePCClientInformation*> GDGamePCClientInformation::instance = std::move(GDGamePCClientInformation::instance_owner());

GDGamePCClientInformation::GDGamePCClientInformation() : GDGamePCClientInformation(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDGamePCClientInformation::javaConstruct() -> void
            {
        (JavaTemps(), JavaSuper<AbeClientInformation>{this, JavaTemps().keep(javaHere(JavaTemps().keep(GDGameSoftwareInfo::getInstance()))->getName() +GDGamePCClientInformation::PC_DESC), JavaTemps().keep(javaHere(JavaTemps().keep(GDGameSoftwareInfo::getInstance()))->getVersion()), JavaTemps().keep(javaHere(JavaTemps().keep(GDGameSoftwareInfo::getInstance()))->getName() +GDGamePCClientInformation::PC_DESC +javaHere(JavaTemps().keep(CommonSeps::getInstance()))->SPACE +javaHere(JavaTemps().keep(GDGameSoftwareInfo::getInstance()))->getVersion()), JavaTemps().keep(javaHere(JavaTemps().keep(GDGameSoftwareInfo::getInstance()))->toShortString())});


                            //For kotlin this is before the body of the constructor.
                    
}




        #endif //ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMEPCCLIENTINFORMATION_CPP

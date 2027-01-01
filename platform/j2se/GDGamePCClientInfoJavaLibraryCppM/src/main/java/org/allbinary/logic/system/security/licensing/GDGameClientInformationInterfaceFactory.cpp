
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
        



        #ifndef ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMECLIENTINFORMATIONINTERFACEFACTORY_CPP
        #define ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMECLIENTINFORMATIONINTERFACEFACTORY_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/logic/system/security/licensing/ClientInformationFactory.h")
#include "org/allbinary/logic/system/security/licensing/ClientInformationFactory.h"
#elif __has_include("ClientInformationFactory.h")
#include "ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/GDGamePCClientInformation.h")
#include "org/allbinary/logic/system/security/licensing/GDGamePCClientInformation.h"
#elif __has_include("GDGamePCClientInformation.h")
#include "GDGamePCClientInformation.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/ClientInformation.h")
#include "org/allbinary/logic/system/security/licensing/ClientInformation.h"
#elif __has_include("ClientInformation.h")
#include "ClientInformation.h"
#endif


GDGameClientInformationInterfaceFactory::GDGameClientInformationInterfaceFactory() : GDGameClientInformationInterfaceFactory(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDGameClientInformationInterfaceFactory::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<ClientInformationFactory>{this});
        }
        
GDGameClientInformationInterfaceFactory::GDGameClientInformationInterfaceFactory(JavaBlank javaBlank) : ClientInformationFactory(javaBlank) {
            (void) javaBlank;
        }

        decltype(GDGameClientInformationInterfaceFactory::instance) GDGameClientInformationInterfaceFactory::instance = (JavaTemps(), JavaNew<GDGameClientInformationInterfaceFactory>().get());

    auto GDGameClientInformationInterfaceFactory::getFactoryInstance() -> ClientInformationFactory*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDGameClientInformationInterfaceFactory::instance;
}


    auto GDGameClientInformationInterfaceFactory::getInstance() -> ClientInformation*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return GDGamePCClientInformation::instance;
}




        #endif //ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMECLIENTINFORMATIONINTERFACEFACTORY_CPP

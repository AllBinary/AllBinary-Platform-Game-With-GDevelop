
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
        



        #ifndef ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMECLIENTINFORMATIONINTERFACEFACTORY_H
        #define ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMECLIENTINFORMATIONINTERFACEFACTORY_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/logic/system/security/licensing/ClientInformationFactory.h"
#if !__has_include("org/allbinary/logic/system/security/licensing/GDGamePCClientInformation.h") && __has_include("GDGamePCClientInformation.h")
#include "GDGamePCClientInformation.h"
#else
class GDGamePCClientInformation;
#endif
#if !__has_include("org/allbinary/logic/system/security/licensing/ClientInformation.h") && __has_include("ClientInformation.h")
#include "ClientInformation.h"
#else
class ClientInformation;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGameClientInformationInterfaceFactory: public ClientInformationFactory {

    private: static /*final*/JavaFin<ClientInformationFactory*> instance;

    public: static ClientInformationFactory* getFactoryInstance();


            
    public: GDGameClientInformationInterfaceFactory();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDGameClientInformationInterfaceFactory(JavaBlank javaBlank);
        
    public: virtual ClientInformation* getInstance();


};

            


        #endif //ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMECLIENTINFORMATIONINTERFACEFACTORY_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMECLIENTINFORMATIONINTERFACEFACTORY_H_COMPLETE)
        #define ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMECLIENTINFORMATIONINTERFACEFACTORY_H_COMPLETE
        #if __has_include("org/allbinary/logic/system/security/licensing/ClientInformationFactory.h")
#include "org/allbinary/logic/system/security/licensing/ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/GDGamePCClientInformation.h")
#include "org/allbinary/logic/system/security/licensing/GDGamePCClientInformation.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/ClientInformation.h")
#include "org/allbinary/logic/system/security/licensing/ClientInformation.h"
#endif

        #endif
    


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
        



        #ifndef ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMEPCCLIENTINFORMATION_H
        #define ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMEPCCLIENTINFORMATION_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
class CommonSeps;
class GDGameSoftwareInfo;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/logic/system/security/licensing/AbeClientInformation.h"

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGamePCClientInformation: public AbeClientInformation {

    private: static JavaVar<GDGamePCClientInformation*>& instance_owner();
    /*protected*/ public: static /*final*/JavaFin<GDGamePCClientInformation*> instance;

    private: static inline const /*final*/std::string PC_DESC = "PC";

    public: using JavaTwoStep = void;
    public: explicit GDGamePCClientInformation(JavaBlank javaBlank);
        
public: GDGamePCClientInformation();
public: void javaConstruct();


};

            


        #endif //ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMEPCCLIENTINFORMATION_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMEPCCLIENTINFORMATION_H_COMPLETE)
        #define ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMEPCCLIENTINFORMATION_H_COMPLETE
        #if __has_include(<org/allbinary/string/CommonSeps.h>)
#include <org/allbinary/string/CommonSeps.h>
#endif
#if __has_include(<org/allbinary/game/canvas/GDGameSoftwareInfo.h>)
#include <org/allbinary/game/canvas/GDGameSoftwareInfo.h>
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/AbeClientInformation.h")
#include "org/allbinary/logic/system/security/licensing/AbeClientInformation.h"
#endif

        #endif
    

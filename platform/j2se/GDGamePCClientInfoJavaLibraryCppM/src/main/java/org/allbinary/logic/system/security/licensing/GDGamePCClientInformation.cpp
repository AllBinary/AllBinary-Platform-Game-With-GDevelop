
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
        
#include <org/allbinary/game/ag/ai/sequence/SequenceAI.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>
#include <org/allbinary/media/graphics/geography/map/BasicGeographicMap.h>
#include <org/microemu/util/RecordStoreImpl.h>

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

auto GDGamePCClientInformation::instance_owner() -> GDGamePCClientInformation* { static std::unique_ptr<GDGamePCClientInformation> value(new GDGamePCClientInformation()); return value.get(); }
GDGamePCClientInformation* GDGamePCClientInformation::instance = GDGamePCClientInformation::instance_owner();

GDGamePCClientInformation::GDGamePCClientInformation() : AbeClientInformation(GDGameSoftwareInfo::getInstance()->getName() +GDGamePCClientInformation::PC_DESC, GDGameSoftwareInfo::getInstance()->getVersion(), GDGameSoftwareInfo::getInstance()->getName() +GDGamePCClientInformation::PC_DESC +CommonSeps::getInstance()->SPACE +GDGameSoftwareInfo::getInstance()->getVersion(), GDGameSoftwareInfo::getInstance()->toShortString()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}




        #endif //ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMEPCCLIENTINFORMATION_CPP

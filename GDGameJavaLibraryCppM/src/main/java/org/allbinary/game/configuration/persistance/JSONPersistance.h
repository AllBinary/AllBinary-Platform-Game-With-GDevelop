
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
        



        #ifndef ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_JSONPERSISTANCE_H
        #define ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_JSONPERSISTANCE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Integer.h"
        
#include <java/io/ByteArrayInputStream.h>
#include <java/io/ByteArrayOutputStream.h>
#include <java/io/DataInputStream.h>
#include <java/io/DataOutputStream.h>
class RecordEnumeration;
class RecordStore;
class TsUtil;
class StringMaker;
class SmallIntegerSingletonFactory;
class StringUtil;
class AbeClientInformationInterface;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/configuration/persistance/BasicPersitance.h"
#if !__has_include("org/allbinary/game/configuration/persistance/NullRecordFilter.h") && __has_include("NullRecordFilter.h")
#include "NullRecordFilter.h"
#else
class NullRecordFilter;
#endif
#if !__has_include("org/allbinary/game/configuration/persistance/NullRecordComparator.h") && __has_include("NullRecordComparator.h")
#include "NullRecordComparator.h"
#else
class NullRecordComparator;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class JSONPersistance: public BasicPersitance {

    private: static inline const /*final*/std::string JSON_ = "JSON ";

    public: static std::string recordName(std::string fullName);

    public: using JavaTwoStep = void;
    public: explicit JSONPersistance(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<TsUtil*> tsUtil = {};

public: JSONPersistance(std::string recordId);
public: void javaConstruct(std::string recordId);

    public: virtual std::string getRecordId(AbeClientInformationInterface* client);

                //@Throws(Exception.constructor)
            
    public: virtual void loadAll(AbeClientInformationInterface* abeClientInformation);

                //@Throws(Exception.constructor)
            
    public: virtual void loadAll(AbeClientInformationInterface* abeClientInformation, int32_t size);

                //@Throws(Exception.constructor)
            
    public: virtual void save(AbeClientInformationInterface* abeClientInformation, std::string stringAsJSON);

    public: virtual std::string getJSONAsString();

    private: void javaFields();


};

            


        #endif //ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_JSONPERSISTANCE_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_JSONPERSISTANCE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_JSONPERSISTANCE_H_COMPLETE
        #if __has_include(<java/io/ByteArrayInputStream.h>)
#include <java/io/ByteArrayInputStream.h>
#endif
#if __has_include(<java/io/ByteArrayOutputStream.h>)
#include <java/io/ByteArrayOutputStream.h>
#endif
#if __has_include(<java/io/DataInputStream.h>)
#include <java/io/DataInputStream.h>
#endif
#if __has_include(<java/io/DataOutputStream.h>)
#include <java/io/DataOutputStream.h>
#endif
#if __has_include(<javax/microedition/rms/RecordEnumeration.h>)
#include <javax/microedition/rms/RecordEnumeration.h>
#endif
#if __has_include(<javax/microedition/rms/RecordStore.h>)
#include <javax/microedition/rms/RecordStore.h>
#endif
#if __has_include(<org/allbinary/TsUtil.h>)
#include <org/allbinary/TsUtil.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringMaker.h>)
#include <org/allbinary/logic/string/StringMaker.h>
#endif
#if __has_include(<org/allbinary/logic/math/SmallIntegerSingletonFactory.h>)
#include <org/allbinary/logic/math/SmallIntegerSingletonFactory.h>
#endif
#if __has_include(<org/allbinary/logic/string/StringUtil.h>)
#include <org/allbinary/logic/string/StringUtil.h>
#endif
#if __has_include(<org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h>)
#include <org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h>
#endif
#if __has_include("org/allbinary/game/configuration/persistance/BasicPersitance.h")
#include "org/allbinary/game/configuration/persistance/BasicPersitance.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/NullRecordFilter.h")
#include "org/allbinary/game/configuration/persistance/NullRecordFilter.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/NullRecordComparator.h")
#include "org/allbinary/game/configuration/persistance/NullRecordComparator.h"
#endif

        #endif
    

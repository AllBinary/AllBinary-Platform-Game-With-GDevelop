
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
        



        #ifndef ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_JSONPERSISTANCE_CPP
        #define ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_JSONPERSISTANCE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/configuration/persistance/JSONPersistance.h"
        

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

      
#include <javax/microedition/rms/RecordEnumeration.h>

      
#include <javax/microedition/rms/RecordStore.h>

      
#include <org/allbinary/TsUtil.h>

      
#include <org/allbinary/logic/string/StringMaker.h>

      
#include <org/allbinary/logic/math/SmallIntegerSingletonFactory.h>

      
#include <org/allbinary/logic/string/StringUtil.h>

      
#include <org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/configuration/persistance/BasicPersitance.h")
#include "org/allbinary/game/configuration/persistance/BasicPersitance.h"
#elif __has_include("BasicPersitance.h")
#include "BasicPersitance.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/NullRecordFilter.h")
#include "org/allbinary/game/configuration/persistance/NullRecordFilter.h"
#elif __has_include("NullRecordFilter.h")
#include "NullRecordFilter.h"
#endif
#if __has_include("org/allbinary/game/configuration/persistance/NullRecordComparator.h")
#include "org/allbinary/game/configuration/persistance/NullRecordComparator.h"
#elif __has_include("NullRecordComparator.h")
#include "NullRecordComparator.h"
#endif


JSONPersistance::JSONPersistance(JavaBlank javaBlank) : BasicPersitance(javaBlank) {
            (void) javaBlank;
        }

        
JSONPersistance::JSONPersistance(std::string recordId) : JSONPersistance(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(recordId));
        }
        
auto JSONPersistance::javaConstruct(std::string recordId) -> void
            {
        (JavaTemps(), JavaSuper<BasicPersitance>{this, recordId});
        (JavaTemps(), this->javaFields());


                            //For kotlin this is before the body of the constructor.
                    
}


    auto JSONPersistance::getRecordId(AbeClientInformationInterface* client) -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JSONPersistance::recordName(JavaTemps().keep(BasicPersitance::getRecordId(client))));;
}


    auto JSONPersistance::recordName(std::string fullName) -> std::string{

                        if((JavaTemps(), JavaString::length(fullName) <= 32))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return fullName;

                                    }
                                

    std::string suffix = (JavaTemps(), Integer.toHexString(JavaTemps().keep(JavaString::hashCode(fullName))));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::substring(fullName, int32_t(0), JavaTemps().keep(31 -JavaString::length(suffix))))) +JavaString::valueOf("_"))) +JavaString::valueOf(suffix));
}


                //@Throws(Exception.constructor)
            
    auto JSONPersistance::loadAll(AbeClientInformationInterface* abeClientInformation) -> void{
(JavaTemps(), this->loadAll(abeClientInformation, 1));
    
}


                //@Throws(Exception.constructor)
            
    auto JSONPersistance::loadAll(AbeClientInformationInterface* abeClientInformation, int32_t size) -> void{

    JavaFin<RecordStore*> recordStore = (JavaTemps(), javaFresh(RecordStore::openRecordStore(JavaTemps().keep(this->getRecordId(abeClientInformation)), true)));;
    

    JavaFin<RecordEnumeration*> recordEnum = (JavaTemps(), javaFresh(recordStore->enumerateRecords(javaRaw(NullRecordFilter::NULL_RECORD_FILTER), javaRaw(NullRecordComparator::NULL_RECORD_COMPARATOR), true)));;
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep((JavaNew<StringMaker>().get())))->append(JavaTemps().keep(javaHere(this->persistanceStrings)->NUMBER_OF_RECORDS))))->appendint(JavaTemps().keep(recordEnum->numRecords())))))); return javaHere(this->logUtil)->putF(std::move(javaOrdered1), this, JavaTemps().keep(javaHere(this->persistanceStrings)->LOAD_ALL)); }());
    

    JavaFin<SmallIntegerSingletonFactory*> smallIntegerSingletonFactory = (JavaTemps(), javaFresh(SmallIntegerSingletonFactory::getInstance()));;
    

    JavaFin<StringMaker*> stringBuffer = (JavaTemps(), javaFresh(JavaNew<StringMaker>().get()));;
    

    JavaVar<ByteArrayInputStream*> byteArrayInputStream;;
    

    JavaVar<DataInputStream*> inputStream;;
    

    std::string value;;
    

    int32_t id= 0;;
    

        while((JavaTemps(), recordEnum->hasNextElement()))
        {
(JavaTemps(), id= recordEnum->nextRecordId());
    
(JavaTemps(), stringBuffer->delete_(int32_t(0), JavaTemps().keep(stringBuffer->length())));
    
(JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(stringBuffer->append(javaRaw(JSONPersistance::JSON_))))->append(JavaTemps().keep(javaHere(this->persistanceStrings)->LOADING_ID))))->appendint(id))))); return javaHere(this->logUtil)->putF(std::move(javaOrdered1), this, JavaTemps().keep(javaHere(this->persistanceStrings)->LOAD_ALL)); }());
    
(JavaTemps(), byteArrayInputStream= javaFresh(JavaNew<ByteArrayInputStream>(JavaTemps().keep(javaHere(this->tsUtil)->getRecord(javaRaw(recordStore), id))).get()));
    
(JavaTemps(), inputStream= javaFresh(JavaNew<DataInputStream>(javaRaw(byteArrayInputStream)).get()));
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), value= inputStream->readUTF());
    
(JavaTemps(), javaHere(this->logUtil)->putF(value, this, JavaTemps().keep(javaHere(this->persistanceStrings)->LOAD_ALL)));
    
(JavaTemps(), javaHere(this->valueList)->add(value));
    
}

(JavaTemps(), javaHere(this->idList)->add(JavaTemps().keep(smallIntegerSingletonFactory->getAt(id))));
    
}

(JavaTemps(), recordStore->closeRecordStore());
    
}


                //@Throws(Exception.constructor)
            
    auto JSONPersistance::save(AbeClientInformationInterface* abeClientInformation, std::string stringAsJSON) -> void{
(JavaTemps(), javaHere(this->logUtil)->putF(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep((JavaNew<StringMaker>().get())))->append(javaRaw(JSONPersistance::JSON_))))->append(JavaTemps().keep(javaHere(this->persistanceStrings)->SAVING))))->append(stringAsJSON)))), this, JavaTemps().keep(javaHere(this->commonStrings)->SAVE)));
    

    JavaFin<RecordStore*> recordStore = (JavaTemps(), javaFresh(RecordStore::openRecordStore(JavaTemps().keep(this->getRecordId(abeClientInformation)), true)));;
    

    JavaFin<ByteArrayOutputStream*> byteArrayOutputStream = (JavaTemps(), javaFresh(JavaNew<ByteArrayOutputStream>().get()));;
    

    JavaFin<DataOutputStream*> outputStream = (JavaTemps(), javaFresh(JavaNew<DataOutputStream>(javaRaw(byteArrayOutputStream)).get()));;
    
(JavaTemps(), outputStream->writeUTF(JavaTemps().keep(JavaBoxes::unbox<std::string>(stringAsJSON))));
    

    JavaArray<int8_t> savedGameBytes = (JavaTemps(), byteArrayOutputStream->toByteArray());;
    

        {
        
        auto finallyFunction_N68108 = [&]() {
            (JavaTemps(), recordStore->closeRecordStore());
    

        };
        
        struct FinallyGuard_N68108 { decltype(finallyFunction_N68108)& function; bool active; ~FinallyGuard_N68108() noexcept(false) { if (active) function(); } } finallyGuard_N68108{finallyFunction_N68108, true};
        try {
        
        {
            
    JavaFin<RecordEnumeration*> records = (JavaTemps(), javaFresh(recordStore->enumerateRecords(javaRaw(NullRecordFilter::NULL_RECORD_FILTER), javaRaw(NullRecordComparator::NULL_RECORD_COMPARATOR), false)));;
    

        {
        
        auto finallyFunction_N68232 = [&]() {
            (JavaTemps(), records->destroy());
    

        };
        
        struct FinallyGuard_N68232 { decltype(finallyFunction_N68232)& function; bool active; ~FinallyGuard_N68232() noexcept(false) { if (active) function(); } } finallyGuard_N68232{finallyFunction_N68232, true};
        try {
        
        {
            
                        if((JavaTemps(), records->hasNextElement()))
                        
                                    {
                                    (JavaTemps(), recordStore->setRecord(JavaTemps().keep(records->nextRecordId()), savedGameBytes, int32_t(0), JavaTemps().keep(savedGameBytes.javaLength())));
    

                                    }
                                
                        else {
                            (JavaTemps(), recordStore->addRecord(savedGameBytes, int32_t(0), JavaTemps().keep(savedGameBytes.javaLength())));
    

                        }
                            

        }

        } catch (...) {
            finallyGuard_N68232.active = false;
            (JavaTemps(), finallyFunction_N68232());
            throw;
        }
        }


        }

        } catch (...) {
            finallyGuard_N68108.active = false;
            (JavaTemps(), finallyFunction_N68108());
            throw;
        }
        }

}


    auto JSONPersistance::getJSONAsString() -> std::string{

                        if((JavaTemps(), javaHere(this->valueList)->size() > 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::unbox<std::string>(JavaTemps().keep(javaHere(this->valueList)->get(int32_t(0)))));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(StringUtil::getInstance()))->EMPTY_STRING);
}


    auto JSONPersistance::javaFields() -> void{
(JavaTemps(), this->tsUtil= javaFresh(TsUtil::getInstance()));
    
}




        #endif //ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_JSONPERSISTANCE_CPP

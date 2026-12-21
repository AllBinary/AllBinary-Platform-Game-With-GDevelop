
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
        
#include <org/allbinary/game/layer/GDGameLayer.h>
#include <org/allbinary/graphics/form/CommandCurrentSelectionForm.h>
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>
#include <org/allbinary/graphics/form/ScrollSelectionForm.h>
#include <org/allbinary/game/ag/ai/sequence/SequenceAI.h>
#include <org/allbinary/game/layer/CollidableCompositeLayer.h>
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h>
#include <org/allbinary/game/combat/damage/AnimationDamageFloaters.h>
#include <org/allbinary/game/combat/damage/PtsDamageFloaters.h>
#include <org/allbinary/util/ImmutableBasicArrayList.h>
#include <org/allbinary/game/init/GDGameStaticInitializerFactory.h>
#include <org/allbinary/game/input/event/DownGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/DownKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpGameKeyEventHandlerBase.h>
#include <org/allbinary/game/input/event/UpKeyEventHandlerBase.h>
#include <org/allbinary/game/input/GameKey.h>
#include <org/allbinary/game/input/J2MEGameKey.h>
#include <org/allbinary/game/input/PCGameKey.h>
#include <org/allbinary/game/score/RecordStoreHighScores.h>
#include <org/allbinary/input/motion/button/CurrentlyPressedTouchButtonSingletonDebug.h>
#include <org/allbinary/layer/AllBinaryLayerManager.h>
#include <org/allbinary/layer/LayerManagerLogging.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>
#include <org/microemu/util/RecordStoreImpl.h>

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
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


JSONPersistance::JSONPersistance(std::string recordId) : BasicPersitance(recordId), tsUtil(TsUtil::getInstance()){

                        //super/this constructor call is in the constructor initializer list.
                        

                            //For kotlin this is before the body of the constructor.
                    
}


                //@Throws(Exception.constructor)
            
    auto JSONPersistance::loadAll(AbeClientInformationInterface* abeClientInformation) -> void{
this->loadAll(abeClientInformation, 1);
    
}


                //@Throws(Exception.constructor)
            
    auto JSONPersistance::loadAll(AbeClientInformationInterface* abeClientInformation, int32_t size) -> void{

    RecordStore* recordStore = RecordStore::openRecordStore(this->getRecordId(abeClientInformation), true);;
    

    RecordEnumeration* recordEnum = ([](auto* receiver, auto&&... values) -> decltype(receiver->enumerateRecords(values...)) { if (auto* widget = dynamic_cast<RecordStoreImpl*>(receiver)) return widget->RecordStoreImpl::enumerateRecords(values...); return receiver->enumerateRecords(values...); }(recordStore, NullRecordFilter::NULL_RECORD_FILTER, NullRecordComparator::NULL_RECORD_COMPARATOR, true));;
    
this->logUtil->putF(JavaString::valueOf((new StringMaker())->append(this->persistanceStrings->NUMBER_OF_RECORDS)->appendint(recordEnum->numRecords())), this, this->persistanceStrings->LOAD_ALL);
    

    SmallIntegerSingletonFactory* smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();;
    

    StringMaker* stringBuffer = new StringMaker();;
    

    ByteArrayInputStream* byteArrayInputStream;;
    

    DataInputStream* inputStream;;
    

    std::string value;;
    

    int32_t id= 0;;
    

        while(recordEnum->hasNextElement())
        {
id= recordEnum->nextRecordId();
    
stringBuffer->delete_(int32_t(0), stringBuffer->length());
    
this->logUtil->putF(JavaString::valueOf(stringBuffer->append(JSONPersistance::JSON_)->append(this->persistanceStrings->LOADING_ID)->appendint(id)), this, this->persistanceStrings->LOAD_ALL);
    
byteArrayInputStream= new ByteArrayInputStream(this->tsUtil->getRecord(recordStore, id));
    
inputStream= new DataInputStream(byteArrayInputStream);
    



        
                        for (
    int32_t index = 0;index < size; index++)
        {
value= inputStream->readUTF();
    
this->logUtil->putF(value, this, this->persistanceStrings->LOAD_ALL);
    
([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->valueList, value));;
    
}

([](auto* receiver, auto&&... values) -> decltype(receiver->add(values...)) { if (auto* widget = dynamic_cast<ImmutableBasicArrayList*>(receiver)) return widget->ImmutableBasicArrayList::add(values...); return receiver->add(values...); }(this->idList, smallIntegerSingletonFactory->getAt(id)));;
    
}

([](auto* receiver, auto&&... values) -> decltype(receiver->closeRecordStore(values...)) { if (auto* widget = dynamic_cast<RecordStoreImpl*>(receiver)) return widget->RecordStoreImpl::closeRecordStore(values...); return receiver->closeRecordStore(values...); }(recordStore));;
    
}


                //@Throws(Exception.constructor)
            
    auto JSONPersistance::save(AbeClientInformationInterface* abeClientInformation, std::string stringAsJSON) -> void{
this->logUtil->putF(JavaString::valueOf((new StringMaker())->append(JSONPersistance::JSON_)->append(this->persistanceStrings->SAVING)->append(stringAsJSON)), this, this->commonStrings->SAVE);
    

    RecordStore* recordStore = RecordStore::openRecordStore(this->getRecordId(abeClientInformation), true);;
    

    ByteArrayOutputStream* byteArrayOutputStream = new ByteArrayOutputStream();;
    

    DataOutputStream* outputStream = new DataOutputStream(byteArrayOutputStream);;
    
outputStream->writeUTF(JavaBoxes::unbox<std::string>(stringAsJSON));
    

    std::vector<int8_t> savedGameBytes = byteArrayOutputStream->toByteArray();;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->addRecord(values...)) { if (auto* widget = dynamic_cast<RecordStoreImpl*>(receiver)) return widget->RecordStoreImpl::addRecord(values...); return receiver->addRecord(values...); }(recordStore, savedGameBytes, int32_t(0), static_cast<int32_t>(savedGameBytes.size())));;
    
([](auto* receiver, auto&&... values) -> decltype(receiver->closeRecordStore(values...)) { if (auto* widget = dynamic_cast<RecordStoreImpl*>(receiver)) return widget->RecordStoreImpl::closeRecordStore(values...); return receiver->closeRecordStore(values...); }(recordStore));;
    
}


    auto JSONPersistance::getJSONAsString() -> std::string{

                        if(this->valueList->size() > 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaBoxes::unbox<std::string>(this->valueList->get(int32_t(0)));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return StringUtil::getInstance()->EMPTY_STRING;
}




        #endif //ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_JSONPERSISTANCE_CPP

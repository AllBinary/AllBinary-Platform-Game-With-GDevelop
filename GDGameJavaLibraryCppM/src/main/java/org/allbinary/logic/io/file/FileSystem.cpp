
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2026 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_LOGIC_IO_FILE_FILESYSTEM_CPP
        #define ORG_ALLBINARY_LOGIC_IO_FILE_FILESYSTEM_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/logic/io/file/FileSystem.h"
        
#include <org/allbinary/game/layer/GDGameLayer.h>
#include <org/allbinary/graphics/form/CommandCurrentSelectionForm.h>
#include <org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h>
#include <org/allbinary/graphics/form/ScrollSelectionForm.h>
#include <org/allbinary/game/ag/ai/sequence/SequenceAI.h>
#include <org/allbinary/game/layer/CollidableCompositeLayer.h>
#include <org/allbinary/canvas/GameStatisticsFactory.h>
#include <org/allbinary/game/ag/ai/DiveAndDirectionalTrackingAI.h>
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
#include <org/allbinary/layer/AllBinaryLayerManager.h>
#include <org/allbinary/layer/LayerManagerLogging.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>
#include <string>
#include <type_traits>
#include <vector>
template<class T, class A> static bool cppDesktopNull(const std::vector<T,A>& value) { return value.empty(); }
template<class T> static bool cppDesktopNull(const T& value) {
    if constexpr (std::is_same_v<T, std::string>) return value.empty();
    else if constexpr (std::is_pointer_v<T>) return value == nullptr;
    else return false;
}


            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
#include <org/allbinary/logic/io/path/AbPathData.h>

      
#include <org/allbinary/logic/string/StringMaker.h>

      
#include <org/allbinary/logic/string/StringUtil.h>

      
#include <org/allbinary/logic/system/os/SystemProperties.h>

      
#include <org/allbinary/string/CommonSeps.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/logic/io/file/AbFileSystem.h")
#include "org/allbinary/logic/io/file/AbFileSystem.h"
#elif __has_include("AbFileSystem.h")
#include "AbFileSystem.h"
#endif
#if __has_include("org/allbinary/logic/io/file/FilePathData.h")
#include "org/allbinary/logic/io/file/FilePathData.h"
#elif __has_include("FilePathData.h")
#include "FilePathData.h"
#endif


FileSystem::FileSystem() {
        }
        
    auto FileSystem::PathExists(std::string path) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return AbFileSystem::getInstance()->isDirectoryOrFile(path);;
}


    auto FileSystem::LoadStringFromFileSync(std::string path) -> std::string{

    LogUtil* logUtil = LogUtil::getInstance();;
    

    CommonStrings* commonStrings = CommonStrings::getInstance();;
    
logUtil->putF(path, commonStrings, commonStrings->PROCESS);
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return AbFileSystem::getInstance()->readAsString(path);;
}


    auto FileSystem::DirectoryName(std::string currentDirPath) -> std::string{

    std::string name = AbPathData::getInstance()->removeNameFromPath(currentDirPath);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return name;
}


    auto FileSystem::ReadDirectory(std::string currentDirPath, std::vector<std::string>& fileList) -> std::vector<std::string>{

    int32_t PAGE_SIZE = 15;;
    

    LogUtil* logUtil = LogUtil::getInstance();;
    

    CommonStrings* commonStrings = CommonStrings::getInstance();;
    

    StringUtil* stringUtil = StringUtil::getInstance();;
    

    std::string path = FileSystem::FixPath(currentDirPath);;
    

    std::vector<std::string> realFilePathAsStringArray = AbFileSystem::getInstance()->getFilesAsStringArrayForPath(path);;
    

                        if(realFilePathAsStringArray.empty())
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return std::vector<std::string>(PAGE_SIZE);

                                    }
                                

    int32_t totalPages = (static_cast<int32_t>(realFilePathAsStringArray.size()) /PAGE_SIZE) +1;;
    
fileList= std::vector<std::string>(totalPages *PAGE_SIZE);
    

    int32_t size = static_cast<int32_t>(realFilePathAsStringArray.size());;
    
logUtil->putF(JavaString::valueOf((new StringMaker())->append("FileSystem::ReadDirectory - total files: ")->appendint(size)), currentDirPath, commonStrings->PROCESS);
    

    int32_t remainingPageSize = static_cast<int32_t>(fileList.size()) -static_cast<int32_t>(realFilePathAsStringArray.size());;
    



        
                        for (
    int32_t index = size;index < remainingPageSize; index++)
        {
fileList[index]= stringUtil->EMPTY_STRING;
    
}




        
                        for (
    int32_t index = 0;index < size; index++)
        {
fileList[index]= realFilePathAsStringArray[index];
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return fileList;
}


    auto FileSystem::FixPath(std::string path) -> std::string{

                        if(JavaString::endsWith(path, CommonSeps::getInstance()->COLON))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaString::valueOf(path) +JavaString::valueOf(FilePathData::getInstance()->SEPARATORCHAR);

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return path;
}


    auto FileSystem::UserHomePath() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return SystemProperties::getInstance()->getUserHomePath();;
}


    auto FileSystem::PathDelimiter() -> char{

    char SEPARATOR = FilePathData::getInstance()->SEPARATORCHAR;;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return SEPARATOR;
}


    auto FileSystem::ExtensionName(std::string fullPath) -> std::string{

    AbPathData* pathData = AbPathData::getInstance();;
    

    std::string name = pathData->getNameFromPath(fullPath);;
    

                        if(JavaString::startsWith(name, pathData->EXTENSION_SEP))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return StringUtil::getInstance()->EMPTY_STRING;

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return pathData->getExtensionWithDot(name);;

                        }
                            
}


    auto FileSystem::main(std::vector<std::string> args) -> void{
}




        #endif //ORG_ALLBINARY_LOGIC_IO_FILE_FILESYSTEM_CPP

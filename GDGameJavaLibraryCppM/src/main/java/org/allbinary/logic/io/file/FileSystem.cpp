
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
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
#include <org/allbinary/game/layout/GDScreenshot.h>

      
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


FileSystem::FileSystem() : FileSystem(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto FileSystem::javaConstruct() -> void {
        }
        
FileSystem::FileSystem(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto FileSystem::PathExists(std::string path) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(AbFileSystem::getInstance()))->isDirectoryOrFile(path));;
}


    auto FileSystem::LoadStringFromFileSync(std::string path) -> std::string{

    JavaFin<LogUtil*> logUtil = (JavaTemps(), javaFresh(LogUtil::getInstance()));;
    

    JavaFin<CommonStrings*> commonStrings = (JavaTemps(), javaFresh(CommonStrings::getInstance()));;
    
(JavaTemps(), logUtil->putF(path, javaRaw(commonStrings), JavaTemps().keep(commonStrings->PROCESS)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(AbFileSystem::getInstance()))->readAsString(path));;
}


    auto FileSystem::DirectoryName(std::string currentDirPath) -> std::string{

    std::string name = (JavaTemps(), javaHere(JavaTemps().keep(AbPathData::getInstance()))->removeNameFromPath(currentDirPath));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return name;
}


    auto FileSystem::ReadDirectory(std::string currentDirPath, JavaArray<std::string> fileList_javaParameter) -> JavaArray<std::string>{

    JavaArray<std::string> fileList = javaTake(fileList_javaParameter);;
    

    int32_t PAGE_SIZE = 15;;
    

    JavaFin<LogUtil*> logUtil = (JavaTemps(), javaFresh(LogUtil::getInstance()));;
    

    JavaFin<CommonStrings*> commonStrings = (JavaTemps(), javaFresh(CommonStrings::getInstance()));;
    

    JavaFin<StringUtil*> stringUtil = (JavaTemps(), javaFresh(StringUtil::getInstance()));;
    

    std::string path = (JavaTemps(), FileSystem::FixPath(currentDirPath));;
    

    JavaArray<std::string> realFilePathAsStringArray = (JavaTemps(), javaHere(JavaTemps().keep(AbFileSystem::getInstance()))->getFilesAsStringArrayForPath(path));;
    

                        if((JavaTemps(), cppDesktopNull(realFilePathAsStringArray)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaArray<std::string>(PAGE_SIZE));

                                    }
                                

    int32_t totalPages = (JavaTemps(), (realFilePathAsStringArray.javaLength() /javaDivisor(PAGE_SIZE)) +1);;
    
(JavaTemps(), fileList= JavaArray<std::string>(totalPages *PAGE_SIZE));
    

    int32_t size = (JavaTemps(), realFilePathAsStringArray.javaLength());;
    
(JavaTemps(), logUtil->putF(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep((JavaNew<StringMaker>().get())))->append("FileSystem::ReadDirectory - total files: ")))->appendint(size)))), currentDirPath, JavaTemps().keep(commonStrings->PROCESS)));
    

    int32_t remainingPageSize = (JavaTemps(), fileList.javaLength() -realFilePathAsStringArray.javaLength());;
    



        
                        for (
    int32_t index = size;index < remainingPageSize; index++)
        {
(JavaTemps(), fileList[index]= javaFresh(stringUtil->EMPTY_STRING));
    
}




        
                        for (
    int32_t index = 0;index < size; index++)
        {
(JavaTemps(), fileList[index]= javaFresh(realFilePathAsStringArray[index]));
    
}




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return fileList;
}


    auto FileSystem::FixPath(std::string path) -> std::string{

                        if((JavaTemps(), JavaString::endsWith(path, JavaTemps().keep(javaHere(JavaTemps().keep(CommonSeps::getInstance()))->COLON))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(path) +JavaString::valueOf(JavaTemps().keep(javaHere(JavaTemps().keep(FilePathData::getInstance()))->SEPARATORCHAR)));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return path;
}


    auto FileSystem::DesktopPath() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(GDScreenshot::getInstance()))->desktopPath());;
}


    auto FileSystem::UserHomePath() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(SystemProperties::getInstance()))->getUserHomePath());;
}


    auto FileSystem::PathDelimiter() -> char{

    char SEPARATOR = (JavaTemps(), javaHere(JavaTemps().keep(FilePathData::getInstance()))->SEPARATORCHAR);;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return SEPARATOR;
}


    auto FileSystem::ExtensionName(std::string fullPath) -> std::string{

    JavaFin<AbPathData*> pathData = (JavaTemps(), javaFresh(AbPathData::getInstance()));;
    

    std::string name = (JavaTemps(), pathData->getNameFromPath(fullPath));;
    

                        if((JavaTemps(), JavaString::startsWith(name, JavaTemps().keep(pathData->EXTENSION_SEP))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep(StringUtil::getInstance()))->EMPTY_STRING);

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(pathData->getExtensionWithDot(name));;

                        }
                            
}


    auto FileSystem::main(JavaArray<std::string> args) -> void{
}




        #endif //ORG_ALLBINARY_LOGIC_IO_FILE_FILESYSTEM_CPP

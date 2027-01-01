
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDNATIVEDIRECTORIES_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDNATIVEDIRECTORIES_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDNativeDirectories.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Character.h"
        
            #include "java/lang/SecurityException.h"
        
            #include "java/lang/System.h"
        
#include <java/io/File.h>

      
#include <java/io/IOException.h>

      
#include <org/allbinary/logic/io/file/AbFileSystem.h>

      
#include <org/allbinary/logic/io/file/FileSystem.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDDirectories.h")
#include "org/allbinary/game/canvas/GDDirectories.h"
#elif __has_include("GDDirectories.h")
#include "GDDirectories.h"
#endif
// Native host opt-in. Only single folder names under existing, trusted roots are writable. 

GDNativeDirectories::GDNativeDirectories(JavaBlank javaBlank) : GDDirectories(javaBlank) {
            (void) javaBlank;
        }

        
    auto GDNativeDirectories::installConfigured() -> void{

    std::string root = (JavaTemps(), System.getProperty("allbinary.gd.directoryRoot", ""));;
    

                        if((JavaTemps(), JavaString::isEmpty(root)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

        try {
            (JavaTemps(), GDDirectories::install(JavaTemps().keep(JavaNew<GDNativeDirectories>(JavaTemps().keep(JavaNew<File>(root).get())).get())));
    

                //: 
} catch(IOException& invalidRoot_javaThrown)
            { const auto invalidRoot_javaHeld = javaCaught(invalidRoot_javaThrown); IOException& invalidRoot = *invalidRoot_javaHeld.get(); (void) invalidRoot;
(JavaTemps(), GDDirectories::install(JavaTemps().keep(JavaNew<GDDirectories>().get())));
    
}
 catch(SecurityException& invalidRoot_javaThrown)
            { const auto invalidRoot_javaHeld = javaCaught(invalidRoot_javaThrown); SecurityException& invalidRoot = *invalidRoot_javaHeld.get(); (void) invalidRoot;
(JavaTemps(), GDDirectories::install(JavaTemps().keep(JavaNew<GDDirectories>().get())));
    
}

}


GDNativeDirectories::GDNativeDirectories(File* root) : GDNativeDirectories(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(root));
        }
        
auto GDNativeDirectories::javaConstruct(File* root) -> void
            {
        (JavaTemps(), JavaSuper<GDDirectories>{this});

    JavaFin<File*> approved = (JavaTemps(), javaFresh(GDNativeDirectories::existing(root)));;
    
(JavaTemps(), this->desktop= javaFresh(GDNativeDirectories::existing(JavaTemps().keep(JavaNew<File>(javaRaw(approved), "Desktop").get()))));
    
(JavaTemps(), this->documents= javaFresh(GDNativeDirectories::existing(JavaTemps().keep(JavaNew<File>(javaRaw(approved), "Documents").get()))));
    
}


                //@Throws(IOException.constructor)
            
    auto GDNativeDirectories::existing(File* directory) -> File*{

                        if((JavaTemps(), !javaHere(directory)->isAbsolute() || javaHere(directory)->getParentFile() == 
                                    nullptr
                                 || !javaHere(JavaTemps().keep(AbFileSystem::getInstance()))->isDirectory(JavaTemps().keep(javaHere(directory)->getPath())) || !JavaObjects::equals(directory, JavaTemps().keep(javaHere(directory)->getCanonicalFile()))))
                        
                                    {
                                    throw (JavaTemps(), IOException("Expected an existing, canonical directory"));

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return directory;
}


    auto GDNativeDirectories::desktopPath() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->desktop)->getPath());;
}


    auto GDNativeDirectories::documentsPath() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->documents)->getPath());;
}


    auto GDNativeDirectories::validLeaf(std::string name) -> bool{

                        if((JavaTemps(), JavaString::isEmpty(name) || JavaString::length(name) > 255 || !JavaObjects::equals(name, JavaTemps().keep(JavaString::trim(name))) || JavaString::endsWith(name, ".")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                



        
                        for (
    int32_t index = 0;(JavaTemps(), index < JavaString::length(name)); index++)
        {

    char c = (JavaTemps(), JavaString::charAt(name, index));;
    

                        if((JavaTemps(), !Character::isLetterOrDigit(c) && c != ' ' && c != '_' && c != '-' && c != '.'))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
}


    int32_t dot = (JavaTemps(), JavaString::indexOf(name, '.'));;
    

    std::string base = (JavaTemps(), JavaString::trim(JavaTemps().keep((dot < 0
                        ?
                                name
                                :

                            JavaString::substring(name, int32_t(0), dot)))));;
    

                        if((JavaTemps(), JavaString::isEmpty(base) || JavaString::equalsIgnoreCase(base, "con") || JavaString::equalsIgnoreCase(base, "prn") || JavaString::equalsIgnoreCase(base, "aux") || JavaString::equalsIgnoreCase(base, "nul")))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::length(base) != 4 || !Character::isDigit(JavaTemps().keep(JavaString::charAt(base, 3))) || (!JavaString::regionMatches(base, true, int32_t(0), "com", int32_t(0), 3) && !JavaString::regionMatches(base, true, int32_t(0), "lpt", int32_t(0), 3)));
}


    auto GDNativeDirectories::makeDirectory(std::string path) -> bool{

        try {
            
    JavaVar<File*> parent;;
    

                        if((JavaTemps(), JavaString::startsWith(path, JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->desktopPath())); return javaOrdered1 +FileSystem::PathDelimiter(); }()))))
                        
                                    {
                                    parent= this->desktop;
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaString::startsWith(path, JavaTemps().keep([&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(JavaTemps().keep(this->documentsPath())); return javaOrdered1 +FileSystem::PathDelimiter(); }()))))
                        
                                    {
                                    parent= this->documents;
    

                                    }
                                
                        else {
                            


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                        }
                            

    std::string leaf = (JavaTemps(), JavaString::substring(path, JavaTemps().keep(JavaString::length(JavaTemps().keep(parent->getPath())) +1)));;
    

                        if((JavaTemps(), !GDNativeDirectories::validLeaf(leaf)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    JavaFin<File*> child = (JavaTemps(), javaFresh(JavaNew<File>(JavaTemps().keep(GDNativeDirectories::existing(javaRaw(parent))), leaf).get()));;
    

                        if((JavaTemps(), !JavaObjects::equals(javaRaw(child), JavaTemps().keep(child->getCanonicalFile())) || javaHere(JavaTemps().keep(AbFileSystem::getInstance()))->isDirectoryOrFile(JavaTemps().keep(child->getPath()))))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(child->mkdir());;

                //: 
} catch(IOException& invalidDirectory_javaThrown)
            { const auto invalidDirectory_javaHeld = javaCaught(invalidDirectory_javaThrown); IOException& invalidDirectory = *invalidDirectory_javaHeld.get(); (void) invalidDirectory;



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}
 catch(SecurityException& invalidDirectory_javaThrown)
            { const auto invalidDirectory_javaHeld = javaCaught(invalidDirectory_javaThrown); SecurityException& invalidDirectory = *invalidDirectory_javaHeld.get(); (void) invalidDirectory;



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDNATIVEDIRECTORIES_CPP

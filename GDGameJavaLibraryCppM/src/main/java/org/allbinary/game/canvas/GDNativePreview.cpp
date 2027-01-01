
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDNATIVEPREVIEW_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDNATIVEPREVIEW_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDNativePreview.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/ProcessBuilder.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Thread.h"
        
            #include "java/lang/Runnable.h"
        
#include <java/io/File.h>

      
#include <java/io/FileOutputStream.h>

      
#include <java/io/IOException.h>

      
#include <java/io/InputStream.h>

      
#include <java/net/HttpURLConnection.h>

      
#include <java/net/URL.h>

      
#include <java/net/URLEncoder.h>

      
#include <org/allbinary/logic/communication/log/LogUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/game/canvas/GDPreview.h")
#include "org/allbinary/game/canvas/GDPreview.h"
#elif __has_include("GDPreview.h")
#include "GDPreview.h"
#endif
//#include "org/allbinary/game/canvas/Output.h"
#if __has_include("org/allbinary/game/canvas/StringBuilder.h")
#include "org/allbinary/game/canvas/StringBuilder.h"
#elif __has_include("StringBuilder.h")
#include "StringBuilder.h"
#endif


GDNativePreview::GDNativePreview(JavaBlank javaBlank) : GDPreview(javaBlank) {
            (void) javaBlank;
        }

        
    auto GDNativePreview::installConfigured() -> void{

    std::string home = (JavaTemps(), System.getProperty("allbinary.gd.preview", ""));;
    

                        if((JavaTemps(), JavaString::length(home) == 0 || !javaHere(JavaTemps().keep(GDNativePreview::library(JavaTemps().keep(JavaNew<File>(home).get()))))->isFile()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), GDPreview::install(JavaTemps().keep(JavaNew<GDNativePreview>{JavaTemps().keep(JavaNew<File>(home).get()), JavaTemps().keep(JavaBoxes::value<int32_t>(JavaTemps().keep(Integer.getInteger("allbinary.gd.preview.port", 8097))))}.get())));
    
(JavaTemps(), javaHere(JavaTemps().keep(GDPreview::getInstance()))->load(""));
    
}


GDNativePreview::GDNativePreview(File* home, int32_t port) : GDNativePreview(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(home, port));
        }
        
auto GDNativePreview::javaConstruct(File* home, int32_t port) -> void
            {
        (JavaTemps(), JavaSuper<GDPreview>{this});
        (JavaTemps(), this->javaFields());
(JavaTemps(), this->home= javaFresh(javaHere(home)->getAbsoluteFile()));
    
(JavaTemps(), this->address= javaFresh(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf("http://127.0.0.1:") +JavaString::valueOf(port))) +JavaString::valueOf("/")));
    
}


    auto GDNativePreview::library(File* home) -> File*{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaNew<File>(JavaTemps().keep(JavaNew<File>(home, "lib").get()), "preview.jar").get());
}


    auto GDNativePreview::load(std::string path) -> void{
{
    java::lang::Object::MonitorGuard monitorGuard((JavaTemps(), (JavaTemps(), this->lockObject)));

this->project= path;
    
(JavaTemps(), this->edited= javaFresh(std::string{}));
    
(JavaTemps(), this->shownEdited= javaFresh(std::string{}));
    
(JavaTemps(), this->start());
    


}

}


    auto GDNativePreview::show() -> void{
{
    java::lang::Object::MonitorGuard monitorGuard((JavaTemps(), (JavaTemps(), this->lockObject)));


                        if((JavaTemps(), this->isHeld()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->isShown= true;
    
(JavaTemps(), this->start());
    


}

}


    auto GDNativePreview::show(std::string path, std::string text) -> void{
{
    java::lang::Object::MonitorGuard monitorGuard((JavaTemps(), (JavaTemps(), this->lockObject)));


                        if((JavaTemps(), this->isHeld()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    bool isSame = (JavaTemps(), (text).empty()
                        ?
                                (this->shownEdited).empty()
                                :

                            JavaObjects::equals(text, javaRaw(this->shownEdited)));;
    

                        if(!isSame)
                        
                                    {
                                    this->project= path;
    
this->edited= text;
    
this->shownEdited= text;
    

                                    }
                                
this->isShown= true;
    
(JavaTemps(), this->start());
    


}

}


    auto GDNativePreview::isHeld() -> bool{

    int64_t time = (JavaTemps(), System.currentTimeMillis());;
    

    bool isHeld = time -this->lastShow < GDNativePreview::HELD_MILLIS;;
    
this->lastShow= time;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return isHeld;
}


    auto GDNativePreview::start() -> void{

                        if(!this->isRunning)
                        
                                    {
                                    this->isRunning= true;
    

    JavaFin<Thread*> thread = (JavaTemps(), javaFresh(JavaNew<Thread>(this, "GDPreview").get()));;
    
(JavaTemps(), thread->setDaemon(true));
    
(JavaTemps(), thread->start());
    

                                    }
                                
}


    auto GDNativePreview::run() -> void{

        while(true)
        {

    std::string nextProject;;
    

    std::string nextEdited;;
    

    bool isNextShown= false;;
    
{
    java::lang::Object::MonitorGuard monitorGuard((JavaTemps(), (JavaTemps(), this->lockObject)));

nextProject= this->project;
    
nextEdited= this->edited;
    
isNextShown= this->isShown;
    
(JavaTemps(), this->project= javaFresh(std::string{}));
    
(JavaTemps(), this->edited= javaFresh(std::string{}));
    
this->isShown= false;
    

                        if((JavaTemps(), (nextProject).empty() && !isNextShown))
                        
                                    {
                                    this->isRunning= false;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                


}


        try {
            
    bool isNew = (JavaTemps(), this->connect());;
    

    std::string path = (JavaTemps(), (nextProject).empty() && isNew
                        ?
                                javaRaw(this->lastProject)
                                :

                            nextProject);;
    

                        if((JavaTemps(), !(path).empty() && JavaString::length(path) > 0))
                        
                                    {
                                    this->lastProject= path;
    

    JavaFin<File*> file = (JavaTemps(), javaFresh(JavaNew<File>(path).get()));;
    

    std::string command = (JavaTemps(), GDNativePreview::LOAD +URLEncoder::encode(JavaTemps().keep(javaHere(JavaTemps().keep(file->getAbsoluteFile()))->getParent()), javaRaw(GDNativePreview::ENCODING)));;
    

                        if((JavaTemps(), !(nextEdited).empty()))
                        
                                    {
                                    (JavaTemps(), command= JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(command) +JavaString::valueOf(javaRaw(GDNativePreview::EDITED)))) +JavaString::valueOf(JavaTemps().keep(URLEncoder::encode(JavaTemps().keep(javaHere(JavaTemps().keep(this->write(nextEdited)))->getPath()), javaRaw(GDNativePreview::ENCODING)))));
    

                                    }
                                
(JavaTemps(), this->request(command));
    

                                    }
                                

                        if((JavaTemps(), isNextShown && !JavaObjects::equals(JavaTemps().keep(this->request(javaRaw(GDNativePreview::SHOW))), javaRaw(GDNativePreview::OPEN))))
                        
                                    {
                                    (JavaTemps(), this->open());
    

                                    }
                                

                //: 
} catch(Exception& e_javaThrown)
            { const auto e_javaHeld = javaCaught(e_javaThrown); Exception& e = *e_javaHeld.get(); (void) e;
(JavaTemps(), javaHere(this->logUtil)->put("The preview server did not answer", this, "run", &e));
    
}

}

}


                //@Throws(IOException.constructor)
            
    auto GDNativePreview::write(std::string text) -> File*{

    JavaFin<File*> folder = (JavaTemps(), javaFresh(JavaNew<File>(JavaTemps().keep(JavaNew<File>(javaRaw(this->home), "work").get()), "edited").get()));;
    
(JavaTemps(), folder->mkdirs());
    

    JavaFin<File*> file = (JavaTemps(), javaFresh(JavaNew<File>(javaRaw(folder), "game.json").get()));;
    

    JavaFin<FileOutputStream*> output = (JavaTemps(), javaFresh(JavaNew<FileOutputStream>(javaRaw(file)).get()));;
    

        {
        
        auto finallyFunction_N69688 = [&]() {
            (JavaTemps(), output->close());
    

        };
        
        struct FinallyGuard_N69688 { decltype(finallyFunction_N69688)& function; bool active; ~FinallyGuard_N69688() noexcept(false) { if (active) function(); } } finallyGuard_N69688{finallyFunction_N69688, true};
        try {
        
        {
            (JavaTemps(), output->write(JavaTemps().keep(JavaString::getBytes(text, javaRaw(GDNativePreview::ENCODING)))));
    

        }

        } catch (...) {
            finallyGuard_N69688.active = false;
            (JavaTemps(), finallyFunction_N69688());
            throw;
        }
        }




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(file);
}


                //@Throws(Exception.constructor)
            
    auto GDNativePreview::connect() -> bool{

                        if((JavaTemps(), this->isAnswering()))
                        
                                    {
                                    
                        if((JavaTemps(), JavaString::indexOf(JavaTemps().keep(this->request(javaRaw(GDNativePreview::STATUS))), javaRaw(GDNativePreview::PROTOCOL)) >= 0))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                
(JavaTemps(), this->request(javaRaw(GDNativePreview::STOP)));
    



        
                        for (
    int32_t index = 0;(JavaTemps(), index < GDNativePreview::TRIES && this->isAnswering()); index++)
        {
(JavaTemps(), Thread::sleep(javaRaw(GDNativePreview::TRY_MILLIS)));
    
}


                                    }
                                

    std::string java = (JavaTemps(), System.getProperty("allbinary.gd.preview.java", JavaTemps().keep(javaHere(JavaTemps().keep((JavaNew<File>(JavaTemps().keep(JavaNew<File>(JavaTemps().keep(System.getProperty("java.home")), "bin").get()), "java").get())))->getPath())));;
    

    JavaFin<ProcessBuilder*> builder = (JavaTemps(), javaFresh(JavaNew<ProcessBuilder>(JavaTemps().keep((JavaArray<std::string>
                                                {
                                                    java,"-Xmx2500m","-Dallbinary.preview.parent=true",JavaTemps().keep(JavaString::valueOf("-Djava.io.tmpdir=") +JavaString::valueOf(JavaTemps().keep(javaHere(JavaTemps().keep((JavaNew<File>(javaRaw(this->home), "work").get())))->getPath()))),"-jar",JavaTemps().keep(javaHere(JavaTemps().keep(GDNativePreview::library(javaRaw(this->home))))->getPath()), JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(javaHere(JavaTemps().keep((JavaNew<URL>(javaRaw(this->address)).get())))->getPort())) +JavaString::valueOf("")),JavaTemps().keep(javaHere(this->home)->getPath())
                                                }))).get()));;
    
(JavaTemps(), builder->directory(JavaTemps().keep(JavaNew<File>(JavaTemps().keep(JavaNew<File>(javaRaw(this->home), "templates").get()), "GDToolJavaLibraryM").get())));
    
(JavaTemps(), builder->redirectErrorStream(true));
    
(JavaTemps(), this->process= javaFresh(builder->start()));
    

    JavaFin<Thread*> output = (JavaTemps(), javaFresh(JavaNew<Thread>(JavaTemps().keep(JavaNew<Output>(JavaTemps().keep(javaHere(this->process)->getInputStream())).get()), "GDPreviewOutput").get()));;
    
(JavaTemps(), output->setDaemon(true));
    
(JavaTemps(), output->start());
    



        
                        for (
    int32_t index = 0;index < GDNativePreview::TRIES; index++)
        {
(JavaTemps(), Thread::sleep(javaRaw(GDNativePreview::TRY_MILLIS)));
    

                        if((JavaTemps(), this->isAnswering()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                
}

(JavaTemps(), javaHere(this->process)->destroy());
    
throw (JavaTemps(), IOException(javaRaw(this->address)));
}


    auto GDNativePreview::isAnswering() -> bool{

        try {
            (JavaTemps(), this->request(javaRaw(GDNativePreview::STATUS)));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                //: 
} catch(IOException& notStarted_javaThrown)
            { const auto notStarted_javaHeld = javaCaught(notStarted_javaThrown); IOException& notStarted = *notStarted_javaHeld.get(); (void) notStarted;



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;
}

}


                //@Throws(IOException.constructor)
            
    auto GDNativePreview::request(std::string command) -> std::string{

    JavaFin<HttpURLConnection*> connection = (JavaTemps(), javaFresh(javaCast<HttpURLConnection*>(JavaTemps().keep(javaHere(JavaTemps().keep((JavaNew<URL>(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(javaRaw(this->address)) +JavaString::valueOf("preview/"))) +JavaString::valueOf(command))).get())))->openConnection()))));;
    
(JavaTemps(), connection->setConnectTimeout(javaRaw(GDNativePreview::CONNECT_MILLIS)));
    
(JavaTemps(), connection->setReadTimeout(javaRaw(GDNativePreview::READ_MILLIS)));
    

        {
        
        auto finallyFunction_N71337 = [&]() {
            (JavaTemps(), connection->disconnect());
    

        };
        
        struct FinallyGuard_N71337 { decltype(finallyFunction_N71337)& function; bool active; ~FinallyGuard_N71337() noexcept(false) { if (active) function(); } } finallyGuard_N71337{finallyFunction_N71337, true};
        try {
        
        {
            
                        if((JavaTemps(), connection->getResponseCode() != HttpURLConnection::HTTP_OK))
                        
                                    {
                                    throw (JavaTemps(), IOException(JavaTemps().keep(JavaString::valueOf(JavaTemps().keep(JavaString::valueOf(command) +JavaString::valueOf(" "))) +JavaString::valueOf(JavaTemps().keep(connection->getResponseCode())))));

                                    }
                                

    JavaFin<StringBuilder*> answer = (JavaTemps(), javaFresh(JavaNew<StringBuilder>().get()));;
    

    JavaFin<InputStream*> input = (JavaTemps(), javaFresh(connection->getInputStream()));;
    

        {
        
        auto finallyFunction_N71573 = [&]() {
            (JavaTemps(), javaHere(input)->close());
    

        };
        
        struct FinallyGuard_N71573 { decltype(finallyFunction_N71573)& function; bool active; ~FinallyGuard_N71573() noexcept(false) { if (active) function(); } } finallyGuard_N71573{finallyFunction_N71573, true};
        try {
        
        {
            
    int32_t next = (JavaTemps(), javaHere(input)->read());;
    

        while(next !=  -1)
        {
(JavaTemps(), answer->append(static_cast<char>(next)));
    
(JavaTemps(), next= javaHere(input)->read());
    
}


        }

        } catch (...) {
            finallyGuard_N71573.active = false;
            (JavaTemps(), finallyFunction_N71573());
            throw;
        }
        }




                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaString::valueOf(javaRaw(answer)));;

        }

        } catch (...) {
            finallyGuard_N71337.active = false;
            (JavaTemps(), finallyFunction_N71337());
            throw;
        }
        }

}


                //@Throws(IOException.constructor)
            
    auto GDNativePreview::open() -> void{

                        if((JavaTemps(), JavaObjects::equals("true", JavaTemps().keep(System.getProperty("allbinary.test.blockExternalLaunch")))))
                        
                                    {
                                    (JavaTemps(), javaHere(this->logUtil)->putF(JavaTemps().keep(JavaString::valueOf("Blocked ") +JavaString::valueOf(javaRaw(this->address))), this, "open"));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    std::string system = (JavaTemps(), JavaString::toLowerCase(JavaTemps().keep(JavaString::toLowerCase(JavaTemps().keep(System.getProperty("os.name", ""))))));;
    

    JavaArray<std::string> command;;
    

                        if((JavaTemps(), JavaString::startsWith(system, "windows")))
                        
                                    {
                                    command= 
                                                {
                                                    "rundll32","url.dll,FileProtocolHandler",javaRaw(this->address)
                                                };
    

                                    }
                                
                             else 
                        if((JavaTemps(), JavaString::startsWith(system, "mac")))
                        
                                    {
                                    command= 
                                                {
                                                    "open",javaRaw(this->address)
                                                };
    

                                    }
                                
                        else {
                            command= 
                                                {
                                                    "xdg-open",javaRaw(this->address)
                                                };
    

                        }
                            
(JavaTemps(), javaHere(JavaTemps().keep((JavaNew<ProcessBuilder>(command).get())))->start());
    
}


GDNativePreview::Output::Output(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDNativePreview::Output::Output(InputStream* input) : Output(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(javaRaw(input)));
        }
        
auto GDNativePreview::Output::javaConstruct(InputStream* input) -> void
            {
this->input= input;
    
}


    auto GDNativePreview::Output::run() -> void{

    JavaArray<int8_t> bytes = (JavaTemps(), JavaArray<int8_t>(4096));;
    

        try {
            
        while((JavaTemps(), javaHere(this->input)->read(bytes) >= 0))
        {
}


                //: 
} catch(IOException& closed_javaThrown)
            { const auto closed_javaHeld = javaCaught(closed_javaThrown); IOException& closed = *closed_javaHeld.get(); (void) closed;
}

}


    auto GDNativePreview::javaFields() -> void{
(JavaTemps(), this->logUtil= javaFresh(LogUtil::getInstance()));
    
(JavaTemps(), this->lockObject= javaFresh(new Object()));
    
this->lastProject= "";
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDNATIVEPREVIEW_CPP

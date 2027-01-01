
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_INIT_GDSWTSCREENSHOT_CPP
        #define ORG_ALLBINARY_GAME_INIT_GDSWTSCREENSHOT_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/init/GDSwtScreenshot.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalStateException.h"
        
            #include "java/lang/Runnable.h"
        
#include <java/nio/file/Files.h>

      
#include <java/nio/file/Path.h>

      
#include <java/nio/file/Paths.h>

      
#include <org/allbinary/game/layout/GDScreenshot.h>

      
#include <org/eclipse/swt/EclipseSWT.h>

      
#include <org/eclipse/swt/graphics/EclipseImageData.h>

      
#include <org/eclipse/swt/graphics/EclipseImageLoader.h>

      
#include <org/eclipse/swt/widgets/EclipseDisplay.h>

      
#include <org/microemu/device/DeviceFactory.h>

      
#include <org/microemu/device/swt/SwtDeviceDisplay.h>

      
#include <org/microemu/device/swt/SwtMutableImage.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        

GDSwtScreenshot::GDSwtScreenshot() : GDSwtScreenshot(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDSwtScreenshot::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<GDScreenshot>{this});
        }
        
GDSwtScreenshot::GDSwtScreenshot(JavaBlank javaBlank) : GDScreenshot(javaBlank) {
            (void) javaBlank;
        }

        
                //@Throws(Exception.constructor)
            
    auto GDSwtScreenshot::save(std::string filename) -> void{

    JavaFin<Path*> target = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(Paths::get(filename)))->toAbsolutePath()))->normalize()));;
    

    JavaFin<EclipseDisplay*> display = (JavaTemps(), javaFresh(EclipseDisplay::getDefault()));;
    

    JavaFin<EclipseImageLoader*> loader = (JavaTemps(), javaFresh(JavaNew<EclipseImageLoader>().get()));;
    
(JavaTemps(), display->syncExec(JavaTemps().keep([&]() {
    static thread_local GDSwtScreenshot* anonymousOuter0 = nullptr;
    anonymousOuter0 = this;
    static thread_local EclipseImageLoader* anonymous0_loader{};
    anonymous0_loader = loader;
    class Anonymous0 : public Runnable {
    public:
    using Runnable::Runnable;
    JavaFin<GDSwtScreenshot*> outer = anonymousOuter0;
    JavaVar<EclipseImageLoader*> loader = std::move(anonymous0_loader);

    public: void run(){

    JavaFin<SwtDeviceDisplay*> device = (JavaTemps(), javaFresh(javaCast<SwtDeviceDisplay*>(JavaTemps().keep(javaHere(JavaTemps().keep(DeviceFactory::getDevice()))->getDeviceDisplay()))));;
    

    JavaFin<SwtMutableImage*> frame = (JavaTemps(), javaFresh(device->getDisplayImage()));;
    

                        if((JavaTemps(), frame == 
                                    nullptr
                                 || javaHere(JavaTemps().keep(frame->image))->isDisposed()))
                        
                                    {
                                    throw (JavaTemps(), IllegalStateException("No game frame available"));

                                    }
                                
(JavaTemps(), loader->data= 
                                                {
                                                    JavaTemps().keep(javaHere(JavaTemps().keep(frame->image))->getImageData())
                                                });
    
}

    };
    return JavaNew<Anonymous0>().get();
}())));
    
(JavaTemps(), Files::createDirectories(JavaTemps().keep(target->getParent())));
    
(JavaTemps(), loader->save(JavaTemps().keep(JavaString::valueOf(javaRaw(target))), javaRaw(EclipseSWT::IMAGE_PNG)));
    
}




        #endif //ORG_ALLBINARY_GAME_INIT_GDSWTSCREENSHOT_CPP

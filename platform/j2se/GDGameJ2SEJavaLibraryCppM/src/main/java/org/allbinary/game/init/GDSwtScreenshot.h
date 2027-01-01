
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_INIT_GDSWTSCREENSHOT_H
        #define ORG_ALLBINARY_GAME_INIT_GDSWTSCREENSHOT_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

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
class EclipseSWT;
class EclipseImageData;
class EclipseImageLoader;
class EclipseDisplay;
class DeviceFactory;
class SwtDeviceDisplay;
class SwtMutableImage;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDSwtScreenshot: public GDScreenshot {


            
    public: GDSwtScreenshot();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDSwtScreenshot(JavaBlank javaBlank);
        
                //@Throws(Exception.constructor)
            
    public: void save(std::string filename);


};

            


        #endif //ORG_ALLBINARY_GAME_INIT_GDSWTSCREENSHOT_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_INIT_GDSWTSCREENSHOT_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_INIT_GDSWTSCREENSHOT_H_COMPLETE
        #if __has_include(<java/nio/file/Files.h>)
#include <java/nio/file/Files.h>
#endif
#if __has_include(<java/nio/file/Path.h>)
#include <java/nio/file/Path.h>
#endif
#if __has_include(<java/nio/file/Paths.h>)
#include <java/nio/file/Paths.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDScreenshot.h>)
#include <org/allbinary/game/layout/GDScreenshot.h>
#endif
#if __has_include(<org/eclipse/swt/EclipseSWT.h>)
#include <org/eclipse/swt/EclipseSWT.h>
#endif
#if __has_include(<org/eclipse/swt/graphics/EclipseImageData.h>)
#include <org/eclipse/swt/graphics/EclipseImageData.h>
#endif
#if __has_include(<org/eclipse/swt/graphics/EclipseImageLoader.h>)
#include <org/eclipse/swt/graphics/EclipseImageLoader.h>
#endif
#if __has_include(<org/eclipse/swt/widgets/EclipseDisplay.h>)
#include <org/eclipse/swt/widgets/EclipseDisplay.h>
#endif
#if __has_include(<org/microemu/device/DeviceFactory.h>)
#include <org/microemu/device/DeviceFactory.h>
#endif
#if __has_include(<org/microemu/device/swt/SwtDeviceDisplay.h>)
#include <org/microemu/device/swt/SwtDeviceDisplay.h>
#endif
#if __has_include(<org/microemu/device/swt/SwtMutableImage.h>)
#include <org/microemu/device/swt/SwtMutableImage.h>
#endif

        #endif
    


        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_MEDIA_AUDIO_MUSIC_MUSICSERVICE_CPP
        #define ORG_ALLBINARY_MEDIA_AUDIO_MUSIC_MUSICSERVICE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/media/audio/music/MusicService.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if __has_include("org/allbinary/media/audio/music/BaseMusicService.h")
#include "org/allbinary/media/audio/music/BaseMusicService.h"
#elif __has_include("BaseMusicService.h")
#include "BaseMusicService.h"
#endif


MusicService::MusicService() : MusicService(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto MusicService::javaConstruct() -> void {
        (JavaTemps(), JavaSuper<BaseMusicService>{this});
        }
        
MusicService::MusicService(JavaBlank javaBlank) : BaseMusicService(javaBlank) {
            (void) javaBlank;
        }

        


        #endif //ORG_ALLBINARY_MEDIA_AUDIO_MUSIC_MUSICSERVICE_CPP

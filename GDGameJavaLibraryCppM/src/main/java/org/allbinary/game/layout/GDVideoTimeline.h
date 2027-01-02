
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDVIDEOTIMELINE_H
        #define ORG_ALLBINARY_GAME_LAYOUT_GDVIDEOTIMELINE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Double.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Playback clock for an imported silent clip with equally sized strips of video frames. 
class GDVideoTimeline
            : public virtual Object
             {

    private: static JavaVar<GDVideoTimeline*>& EMPTY_owner();
    public: static JavaOwned<JavaVar<GDVideoTimeline*>, &EMPTY_owner> EMPTY;

    public: using JavaTwoStep = void;
    public: explicit GDVideoTimeline(JavaBlank javaBlank);
        
    private: /*final*/int32_t frames = {};

    private: /*final*/int32_t stripSize = {};

    private: /*final*/double rate = {};

    private: double time_ = {};

    private: bool playing_ = {};

    private: bool loop_ = {};

    private: bool muted_ = {};

    private: bool toggleHeld = {};

    private: bool playingAtToggle = {};

    private: double volume_ = {};

public: GDVideoTimeline(int32_t frames, int32_t stripSize, double rate, bool loop_, double volume_);
public: void javaConstruct(int32_t frames, int32_t stripSize, double rate, bool loop_, double volume_);

    public: bool toggleRequested(bool down);

    public: void play();

    public: void pause();

    public: bool playing();

    public: bool wasPlaying();

    public: bool looping();

    public: bool muted();

    public: void loop(bool enabled);

    public: void mute(bool enabled);

    public: void volume(double value);

    public: double volume();

    public: double duration();

    public: double time();

    public: void seek(double seconds);

    public: void advance(int64_t milliseconds);

    private: int32_t frame();

    public: int32_t strip();

    public: int32_t offset();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDVIDEOTIMELINE_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYOUT_GDVIDEOTIMELINE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYOUT_GDVIDEOTIMELINE_H_COMPLETE
        
        #endif
    

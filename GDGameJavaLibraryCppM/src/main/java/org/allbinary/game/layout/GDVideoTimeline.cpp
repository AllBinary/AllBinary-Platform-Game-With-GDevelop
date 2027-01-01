
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDVIDEOTIMELINE_CPP
        #define ORG_ALLBINARY_GAME_LAYOUT_GDVIDEOTIMELINE_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/layout/GDVideoTimeline.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Double.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // Playback clock for an imported silent clip with equally sized strips of video frames. 

GDVideoTimeline::GDVideoTimeline(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        auto GDVideoTimeline::EMPTY_owner() -> JavaVar<GDVideoTimeline*>& { static JavaOnce<JavaVar<GDVideoTimeline*>> value; return value.get([](JavaVar<GDVideoTimeline*>& made) { made = (JavaTemps(), javaFresh(JavaNew<GDVideoTimeline>(javaOrdered(int32_t(0)),javaOrdered( 1),javaOrdered( 1),javaOrdered( false), int32_t(0)).get())); }); }
/*final*/JavaFin<GDVideoTimeline*> GDVideoTimeline::EMPTY = std::move(GDVideoTimeline::EMPTY_owner());

GDVideoTimeline::GDVideoTimeline(int32_t frames, int32_t stripSize, double rate, bool loop_, double volume_) : GDVideoTimeline(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(frames, stripSize, rate, loop_, volume_));
        }
        
auto GDVideoTimeline::javaConstruct(int32_t frames, int32_t stripSize, double rate, bool loop_, double volume_) -> void
            {

                        if(frames < 0 || stripSize < 1 || !(rate > 0))
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException("Invalid video dimensions"));

                                    }
                                
this->frames= frames;
    
this->stripSize= stripSize;
    
this->rate= rate;
    
this->loop_= loop_;
    
(JavaTemps(), this->volume_= javaFresh(Math::max(int32_t(0), JavaTemps().keep(Math::min(100, volume_)))));
    
}


    auto GDVideoTimeline::toggleRequested(bool down) -> bool{

    bool edge = down && !this->toggleHeld && this->frames > 0;;
    

                        if(edge)
                        
                                    {
                                    this->playingAtToggle= this->playing_;
    

                                    }
                                
this->toggleHeld= down && this->frames > 0;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return edge;
}


    auto GDVideoTimeline::play() -> void{

                        if(this->frames == 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

                        if((JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->time_)); return javaOrdered1 >= this->duration(); }()))
                        
                                    {
                                    this->time_= 0;
    

                                    }
                                
this->playing_= true;
    
}


    auto GDVideoTimeline::pause() -> void{
this->playing_= false;
    
}


    auto GDVideoTimeline::playing() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->playing_;
}


    auto GDVideoTimeline::wasPlaying() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->playingAtToggle;
}


    auto GDVideoTimeline::looping() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->loop_;
}


    auto GDVideoTimeline::muted() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->muted_;
}


    auto GDVideoTimeline::loop(bool enabled) -> void{

                        if(this->frames > 0)
                        
                                    {
                                    this->loop_= enabled;
    

                                    }
                                
}


    auto GDVideoTimeline::mute(bool enabled) -> void{

                        if(this->frames > 0)
                        
                                    {
                                    this->muted_= enabled;
    

                                    }
                                
}


    auto GDVideoTimeline::volume(double value) -> void{

                        if(this->frames > 0)
                        
                                    {
                                    (JavaTemps(), this->volume_= javaFresh(Math::max(int32_t(0), JavaTemps().keep(Math::min(100, javaRaw(value))))));
    

                                    }
                                
}


    auto GDVideoTimeline::volume() -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->volume_;
}


    auto GDVideoTimeline::duration() -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->frames /javaDivisor(javaRaw(this->rate)));
}


    auto GDVideoTimeline::time() -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->time_;
}


    auto GDVideoTimeline::seek(double seconds) -> void{

                        if((JavaTemps(), this->frames > 0 && !Double.isNaN(seconds)))
                        
                                    {
                                    (JavaTemps(), this->time_= javaFresh(Math::max(int32_t(0), JavaTemps().keep(Math::min(JavaTemps().keep(this->duration()), seconds)))));
    

                                    }
                                
}


    auto GDVideoTimeline::advance(int64_t milliseconds) -> void{

                        if(!this->playing_ || milliseconds <= 0)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->time_ += milliseconds *0.001;
    

                        if((JavaTemps(), [&]() -> decltype(auto) { auto&& javaOrdered1 = javaOrdered(javaRaw(this->time_)); return javaOrdered1 >= this->duration(); }()))
                        
                                    {
                                    
                        if(this->loop_)
                        
                                    {
                                    (JavaTemps(), [&]() -> decltype(auto) { auto javaBefore = this->time_; auto&& javaValue = javaOrdered(JavaTemps().keep(javaDivisor(JavaTemps().keep(this->duration())))); this->time_ = javaBefore; return this->time_ %= javaValue; }());
    

                                    }
                                
                        else {
                            (JavaTemps(), this->time_= javaFresh(this->duration()));
    
this->playing_= false;
    

                        }
                            

                                    }
                                
}


    auto GDVideoTimeline::frame() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(Math::max(int32_t(0), JavaTemps().keep(Math::min(this->frames -1, javaNumberCast<int32_t>((this->time_ *this->rate))))));;
}


    auto GDVideoTimeline::strip() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->frame() /javaDivisor(javaRaw(this->stripSize)));
}


    auto GDVideoTimeline::offset() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaRemainder(JavaTemps().keep(this->frame()), javaRaw(this->stripSize)));
}




        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDVIDEOTIMELINE_CPP

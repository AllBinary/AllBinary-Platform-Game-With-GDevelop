
        /*
                *  
                *  AllBinary Open License Version 1 
                *  Copyright (c) 2022 AllBinary 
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDGlobals.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/reflect/Field.h"
            #include "java/lang/NoSuchFieldException.h"
        
            #include "java/lang/Class.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
#include <java/util/HashMap.h>

      
#include <java/util/HashSet.h>

      
#include <javax/microedition/media/Control.h>

      
#include <javax/microedition/media/control/RateControl.h>

      
#include <org/allbinary/game/layout/GDNode.h>

      
#include <org/allbinary/util/BasicArrayList.h>

      
#include <org/allbinary/util/BasicArrayListD.h>

      
#include <javax/microedition/media/Player.h>

      
#include <org/allbinary/media/audio/CompositeSound.h>

      
#include <org/allbinary/media/audio/NoPlayer.h>

      
#include <org/allbinary/media/audio/Sound.h>

      
#include <org/allbinary/media/audio/PlayerComposite.h>

      
#include <org/allbinary/game/identification/GroupFactory.h>

      
#include <org/allbinary/logic/NullUtil.h>

      
#include <org/allbinary/string/CommonStrings.h>

      
#include <org/allbinary/util/ArrayUtil.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/Channel.h"
#if __has_include("org/allbinary/game/canvas/GDExtensionSound.h")
#include "org/allbinary/game/canvas/GDExtensionSound.h"
#elif __has_include("GDExtensionSound.h")
#include "GDExtensionSound.h"
#endif


GDGlobals::GDGlobals() : GDGlobals(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDGlobals::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDGlobals::GDGlobals(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDGlobals::registerExtensionNode(std::string name, GDNode* node) -> void{

                        if(node != 
                                    nullptr
                                )
                        
                                    {
                                    (JavaTemps(), javaHere(this->extensionNodes)->put(name, node));
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDGlobals::extensionNode(std::string name, Object* registry) -> GDNode*{

                        if((JavaTemps(), javaHere(this->extensionNodes)->containsKey(name)))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->extensionNodes)->get(name));;

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaCast<GDNode*>(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(JavaTemps().keep(javaHere(registry)->getClass()))->getField(name)))->get(registry))));
}


GDGlobals::Channel::Channel(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDGlobals::Channel::setVolume(int32_t volume) -> void{
this->volume= volume;
    

                        if(!this->spatial)
                        
                                    {
                                    (JavaTemps(), javaHere(outer)->setPlaybackVolume(javaRaw(this->player), volume));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    double dx = (JavaTemps(), this->x -javaHere(outer)->listenerX);;
    

    double dy = (JavaTemps(), this->y -javaHere(outer)->listenerY);;
    

    double dz = (JavaTemps(), this->z -javaHere(outer)->listenerZ);;
    

    double distance = (JavaTemps(), Math::sqrt(dx *dx +dy *dy +dz *dz));;
    

    double horizontal = (JavaTemps(), Math::hypot(dx, dz));;
    

    double pan = (JavaTemps(), horizontal == 0
                        ?
                                0
                                :

                            dx /javaDivisor(horizontal));;
    

    double level = (JavaTemps(), volume *javaHere(outer)->masterVolume_ *javaHere(outer)->soundShare /javaDivisor(JavaTemps().keep((10000 *Math::max(1, distance)))));;
    

    double angle = (pan +1) *Math::PI /4;;
    
(JavaTemps(), javaHere(this->player)->setVolume(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(level *Math::cos(angle)))))), JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(level *Math::sin(angle))))))));
    
}


GDGlobals::Channel::Channel(PlayerComposite* player, int32_t volume) : Channel(javaBlankValue) {
            (JavaTemps(), this->javaConstruct(javaRaw(player), volume));
        }
        
auto GDGlobals::Channel::javaConstruct(PlayerComposite* player, int32_t volume) -> void
            {
this->player= player;
    
this->volume= volume;
    
}


    auto GDGlobals::positionSound(int32_t index, double x, double y, double z) -> void{

    JavaFin<Channel*> sound = (JavaTemps(), javaFresh(javaHere(this->soundChannels)->get(index)));;
    

                        if(sound == 
                                    nullptr
                                )
                        
                                    {
                                    (JavaTemps(), javaHere(this->pendingSoundPositions)->put(index, JavaTemps().keep((JavaArray<double>{x,y,z}))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
(JavaTemps(), javaHere(sound)->spatial= true);
    
(JavaTemps(), javaHere(sound)->x= x);
    
(JavaTemps(), javaHere(sound)->y= y);
    
(JavaTemps(), javaHere(sound)->z= z);
    
(JavaTemps(), javaHere(sound)->setVolume(JavaTemps().keep(javaHere(sound)->volume)));
    
}


    auto GDGlobals::moveListener(double x, double y, double z) -> void{

                        if(this->listenerX == x && this->listenerY == y && this->listenerZ == z)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->listenerX= x;
    
this->listenerY= y;
    
this->listenerZ= z;
    

                        for (JavaFin<Channel*> sound : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->soundChannels)->values())); }))
                            {

                        if((JavaTemps(), javaHere(sound)->spatial))
                        
                                    {
                                    (JavaTemps(), javaHere(sound)->setVolume(JavaTemps().keep(javaHere(sound)->volume)));
    

                                    }
                                
}

}


    auto GDGlobals::masterVolume() -> double{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->masterVolume_;
}


    auto GDGlobals::setPlaybackVolume(PlayerComposite* player, int32_t requested) -> void{

    int32_t share = (JavaTemps(), javaHere(this->songVolumes)->containsKey(javaRaw(player))
                        ?
                                javaRaw(this->songShare)
                                :

                            javaRaw(this->soundShare));;
    

    int32_t level = (JavaTemps(), javaNumberCast<int32_t>(JavaTemps().keep(Math::round(requested *this->masterVolume_ /100 *share /100))));;
    
(JavaTemps(), javaHere(player)->setVolume(level, level));
    
}


    auto GDGlobals::setSongVolume(PlayerComposite* player, int32_t requested) -> void{
(JavaTemps(), javaHere(this->songVolumes)->put(javaRaw(player), requested));
    
(JavaTemps(), this->setPlaybackVolume(javaRaw(player), requested));
    
}


    auto GDGlobals::songLevel(int32_t requested) -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return requested *this->songShare /100;
}


    auto GDGlobals::setVolumeShares(int32_t songShare, int32_t soundShare) -> void{

                        if(this->songShare == songShare && this->soundShare == soundShare)
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->songShare= songShare;
    
this->soundShare= soundShare;
    

                        for (JavaFin<PlayerComposite*> player : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->songVolumes)->keySet())); }))
                            {
(JavaTemps(), this->setPlaybackVolume(javaRaw(player), JavaTemps().keep(javaHere(this->songVolumes)->get(javaRaw(player)))));
    
}


                        for (JavaFin<Channel*> channel : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->soundChannels)->values())); }))
                            {
(JavaTemps(), javaHere(channel)->setVolume(JavaTemps().keep(javaHere(channel)->volume)));
    
}


                        for (JavaFin<Channel*> channel : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->musicChannels)->values())); }))
                            {
(JavaTemps(), javaHere(channel)->setVolume(JavaTemps().keep(javaHere(channel)->volume)));
    
}

}


    auto GDGlobals::setMasterVolume(double value) -> void{
(JavaTemps(), this->masterVolume_= javaFresh(Math::max(int32_t(0), JavaTemps().keep(Math::min(100, value)))));
    

                        for (JavaFin<Channel*> channel : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->soundChannels)->values())); }))
                            {
(JavaTemps(), javaHere(channel)->setVolume(JavaTemps().keep(javaHere(channel)->volume)));
    
}


                        for (JavaFin<Channel*> channel : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(this->musicChannels)->values())); }))
                            {
(JavaTemps(), javaHere(channel)->setVolume(JavaTemps().keep(javaHere(channel)->volume)));
    
}

}


                //@Throws(Exception.constructor)
            
    auto GDGlobals::playExtensionSound(std::string name) -> void{
(JavaTemps(), this->playExtensionSound(name, 100));
    
}


                //@Throws(Exception.constructor)
            
    auto GDGlobals::playExtensionSound(std::string name, int32_t volume) -> void{

                        if((JavaTemps(), !JavaString::endsWith(name, ".wav") || JavaString::contains(name, "/") || JavaString::contains(name, "\\") || JavaString::contains(name, "..")))
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException("Expected a packaged WAV resource"));

                                    }
                                

                        if((JavaTemps(), !javaHere(this->extensionSounds)->containsKey(name)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->extensionSounds)->put(name, JavaTemps().keep(JavaNew<GDExtensionSound>(name).get())));
    

                                    }
                                

    JavaFin<PlayerComposite*> player = (JavaTemps(), javaFresh(this->prepareAudio(JavaTemps().keep(javaHere(this->extensionSounds)->get(name)))));;
    
(JavaTemps(), this->setPlaybackVolume(javaRaw(player), volume));
    
(JavaTemps(), javaHere(player)->start());
    
}


                //@Throws(Exception.constructor)
            
    auto GDGlobals::prepareAudio(Sound* sound) -> PlayerComposite*{
(JavaTemps(), javaHere(this->loadedSounds)->add(javaRaw(sound)));
    

                        if((JavaTemps(), javaHere(sound)->getPlayerP() == NoPlayer::NO_PLAYER))
                        
                                    {
                                    (JavaTemps(), javaHere(sound)->init());
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaCast<PlayerComposite*>(JavaTemps().keep(javaHere(sound)->getPlayerP())));
}


                //@Throws(Exception.constructor)
            
    auto GDGlobals::includeLoadedAudio(BasicArrayList* sounds) -> void{



        
                        for (
    int32_t i = 0;(JavaTemps(), i < javaHere(sounds)->size()); i++)
        {
(JavaTemps(), javaHere(this->loadedSounds)->add(JavaTemps().keep(javaCast<Sound*>(JavaTemps().keep(javaHere(sounds)->get(i))))));
    
}

}


                //@Throws(Exception.constructor)
            
    auto GDGlobals::unloadAllAudio(JavaArray<BasicArrayList*> channels) -> void{

                        for (JavaFin<Sound*> sound : javaRange([&] { return javaIterable(JavaTemps().keep(JavaNew<HashSet<Sound*>>(javaRaw(this->loadedSounds)).get())); }))
                            {
(JavaTemps(), this->unloadAudio(javaRaw(sound)));
    
}

(JavaTemps(), javaHere(this->musicChannels)->clear());
    
(JavaTemps(), javaHere(this->pendingSoundPositions)->clear());
    
(JavaTemps(), javaHere(this->soundChannels)->clear());
    
(JavaTemps(), javaHere(this->extraChannels)->clear());
    

                        for (JavaFin<BasicArrayList*> list : javaRange([&] { return javaIterable(channels); }))
                            {

                        if(list != 
                                    nullptr
                                )
                        
                                    {
                                    (JavaTemps(), list->clear());
    

                                    }
                                
}

}


    auto GDGlobals::removeChannels(HashMap<int32_t, Channel*>* channels, Player* player) -> void{

    JavaFin<HashSet<int32_t>*> matching = (JavaTemps(), javaFresh(JavaNew<HashSet<int32_t>>().get()));;
    

                        for (int32_t index : javaRange([&] { return javaIterable(JavaTemps().keep(javaHere(channels)->keySet())); }))
                            {

                        if((JavaTemps(), javaHere(JavaTemps().keep(javaHere(channels)->get(index)))->player == player))
                        
                                    {
                                    (JavaTemps(), matching->add(index));
    

                                    }
                                
}


                        for (int32_t index : javaRange([&] { return javaIterable(javaRaw(matching)); }))
                            {
(JavaTemps(), javaHere(channels)->remove(index));
    
}

}


                //@Throws(Exception.constructor)
            
    auto GDGlobals::unloadAudio(Sound* sound) -> void{
(JavaTemps(), javaHere(this->loadedSounds)->remove(javaRaw(sound)));
    

                        if((JavaTemps(), javaHere(sound)->getPlayerP() == NoPlayer::NO_PLAYER))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    JavaFin<Player*> player = (JavaTemps(), javaFresh(javaHere(sound)->getPlayerP()));;
    
(JavaTemps(), GDGlobals::removeChannels(javaRaw(this->soundChannels), javaRaw(player)));
    
(JavaTemps(), GDGlobals::removeChannels(javaRaw(this->musicChannels), javaRaw(player)));
    
(JavaTemps(), javaHere(this->songVolumes)->remove(javaRaw(player)));
    
(JavaTemps(), javaHere(player)->stop());
    
(JavaTemps(), javaHere(player)->deallocate());
    
(JavaTemps(), javaHere(player)->close());
    
(JavaTemps(), javaHere(sound)->setPlayerP(javaRaw(NoPlayer::NO_PLAYER)));
    
}


    auto GDGlobals::musicPaused(int32_t index) -> bool{

    JavaFin<Channel*> music = (JavaTemps(), javaFresh(javaHere(this->musicChannels)->get(index)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(music != 
                                    nullptr
                                 && music->paused);
}


    auto GDGlobals::musicPlaying(int32_t index) -> bool{

    JavaFin<Channel*> music = (JavaTemps(), javaFresh(javaHere(this->musicChannels)->get(index)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(music != 
                                    nullptr
                                 && !music->paused && javaHere(JavaTemps().keep(music->player))->getState() == Player::STARTED);
}


    auto GDGlobals::soundPaused(int32_t index) -> bool{

    JavaFin<Channel*> channel = (JavaTemps(), javaFresh(javaHere(this->soundChannels)->get(index)));;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(channel != 
                                    nullptr
                                 && javaHere(channel)->paused);
}


    auto GDGlobals::soundStopped(int32_t index) -> bool{

    JavaFin<Channel*> channel = (JavaTemps(), javaFresh(javaHere(this->soundChannels)->get(index)));;
    

                        if(channel == 
                                    nullptr
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return true;

                                    }
                                

                        if((JavaTemps(), javaHere(channel)->paused))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return false;

                                    }
                                

    int32_t state = (JavaTemps(), javaHere(JavaTemps().keep(javaHere(channel)->player))->getState());;
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return state == Player::PREFETCHED || state == Player::CLOSED;
}


    auto GDGlobals::channelIndex(GDNode* expression, std::string argument) -> int32_t{

    JavaArray<Object*> objects = (JavaTemps(), JavaArray<Object*>{
                                                            JavaTemps().keep(JavaBoxes::toObject("")),JavaTemps().keep(JavaBoxes::toObject(argument))
                                                        });;
    
(JavaTemps(), javaHere(expression)->processExtensionParams(objects, JavaTemps().keep((JavaArray<int32_t>(2))), JavaTemps().keep((JavaArray<int64_t>(2))), JavaTemps().keep((JavaArray<float>(2)))));
    



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(JavaBoxes::value<int32_t>(JavaTemps().keep((javaHere(expression)->getReturnValue()))));;
}


    auto GDGlobals::channelList(JavaArray<BasicArrayList*> channels, int32_t index) -> BasicArrayList*{

                        if((JavaTemps(), index >= 0 && index < channels.javaLength()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(channels[index]);

                                    }
                                

                        if(index < 0)
                        
                                    {
                                    throw (JavaTemps(), IllegalArgumentException(JavaTemps().keep(JavaString::valueOf("Negative channel ") +JavaString::valueOf(index))));

                                    }
                                

                        if((JavaTemps(), !javaHere(this->extraChannels)->containsKey(index)))
                        
                                    {
                                    (JavaTemps(), javaHere(this->extraChannels)->put(index, JavaTemps().keep(JavaNew<BasicArrayListD>().get())));
    

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->extraChannels)->get(index));;
}


                //@Throws(Exception.constructor)
            
    auto GDGlobals::stopSoundChannel(int32_t index) -> void{

    JavaFin<Channel*> channel = (JavaTemps(), javaFresh(javaHere(this->soundChannels)->remove(index)));;
    

                        if(channel != 
                                    nullptr
                                )
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(channel)->player))->stop());
    

                                    }
                                
}


                //@Throws(Exception.constructor)
            
    auto GDGlobals::stopMusicChannel(int32_t index) -> void{

    JavaFin<Channel*> channel = (JavaTemps(), javaFresh(javaHere(this->musicChannels)->remove(index)));;
    

                        if(channel != 
                                    nullptr
                                )
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep(javaHere(channel)->player))->stop());
    

                                    }
                                
}


    auto GDGlobals::pitch(Channel* channel) -> double{

                        if(channel == 
                                    nullptr
                                )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 1;

                                    }
                                

    JavaFin<Control*> control = (JavaTemps(), javaFresh(javaHere(JavaTemps().keep(javaHere(channel)->player))->getControl("RateControl")));;
    

                        if(
                                        (JavaTemps(), (dynamic_cast<const RateControl*>(javaRaw(control)) != nullptr))
                                    )
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(JavaTemps().keep((javaCast<RateControl*>(javaRaw(control)))))->getRate() /100000.0);

                                    }
                                



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return 1;
}


    auto GDGlobals::applyPitch(PlayerComposite* player, double pitch) -> void{

    JavaFin<Control*> control = (JavaTemps(), javaFresh(javaHere(player)->getControl("RateControl")));;
    

                        if(
                                        (JavaTemps(), (dynamic_cast<const RateControl*>(javaRaw(control)) != nullptr))
                                    )
                        
                                    {
                                    (JavaTemps(), javaHere(JavaTemps().keep((javaCast<RateControl*>(javaRaw(control)))))->setRate(JavaTemps().keep(javaNumberCast<int32_t>(JavaTemps().keep(Math::round(JavaTemps().keep(Math::max(0.5, JavaTemps().keep(Math::min(4, pitch))) *100000)))))));
    

                                    }
                                
}


    auto GDGlobals::trackSound(int32_t index, PlayerComposite* player, int32_t volume) -> void{
(JavaTemps(), javaHere(this->soundChannels)->put(index, JavaTemps().keep(javaConstructInner([&]() { return JavaNew<Channel>(javaRaw(player), volume).get(); }, this))));
    

    JavaArray<double> pending = (JavaTemps(), javaHere(this->pendingSoundPositions)->remove(index));;
    

                        if((JavaTemps(), !cppDesktopNull(pending)))
                        
                                    {
                                    (JavaTemps(), this->positionSound(index, JavaTemps().keep(pending[0]), JavaTemps().keep(pending[1]), JavaTemps().keep(pending[2])));
    

                                    }
                                
}


    auto GDGlobals::trackMusic(int32_t index, PlayerComposite* player, int32_t volume) -> void{
(JavaTemps(), javaHere(this->songVolumes)->put(javaRaw(player), volume));
    
(JavaTemps(), javaHere(this->musicChannels)->put(index, JavaTemps().keep(javaConstructInner([&]() { return JavaNew<Channel>(javaRaw(player), volume).get(); }, this))));
    
}


    auto GDGlobals::javaFields() -> void{
(JavaTemps(), this->extensionNodes= javaFresh(JavaNew<HashMap<std::string, GDNode*>>().get()));
    
(JavaTemps(), this->implicitStructureStrings= javaFresh(JavaNew<HashMap<std::string, std::string>>().get()));
    
this->highScoresTitle= "";
    
(JavaTemps(), this->highScoresNameArray= javaFresh(JavaArray<std::string>(0)));
    
(JavaTemps(), this->highScoresLongArray= javaFresh(JavaArray<int64_t>(0)));
    
this->masterVolume_= 100;
    
(JavaTemps(), this->pendingSoundPositions= javaFresh(JavaNew<HashMap<int32_t, JavaArray<double>>>().get()));
    
this->songShare= 100;
    
this->soundShare= 100;
    
(JavaTemps(), this->songVolumes= javaFresh(JavaNew<HashMap<PlayerComposite*, int32_t>>().get()));
    
(JavaTemps(), this->soundChannels= javaFresh(JavaNew<HashMap<int32_t, Channel*>>().get()));
    
(JavaTemps(), this->musicChannels= javaFresh(JavaNew<HashMap<int32_t, Channel*>>().get()));
    
(JavaTemps(), this->loadedSounds= javaFresh(JavaNew<HashSet<Sound*>>().get()));
    
(JavaTemps(), this->extensionSounds= javaFresh(JavaNew<HashMap<std::string, Sound*>>().get()));
    
(JavaTemps(), this->extraChannels= javaFresh(JavaNew<HashMap<int32_t, BasicArrayList*>>().get()));
    
(JavaTemps(), this->nullUtil= javaFresh(NullUtil::getInstance()));
    
(JavaTemps(), this->arrayUtil= javaFresh(ArrayUtil::getInstance()));
    
(JavaTemps(), this->groupFactory= javaFresh(GroupFactory::getInstance()));
    
(JavaTemps(), this->commonStrings= javaFresh(CommonStrings::getInstance()));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_CPP

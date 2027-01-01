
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
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
#include <java/util/HashMap.h>
#include <java/util/HashSet.h>
class Control;
class RateControl;
class GDNode;
class BasicArrayList;
class BasicArrayListD;
class Player;

class NoPlayer;
class Sound;
class PlayerComposite;
class GroupFactory;
class NullUtil;
class CommonStrings;
class ArrayUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class Channel;
#if !__has_include("org/allbinary/game/canvas/GDExtensionSound.h") && __has_include("GDExtensionSound.h")
#include "GDExtensionSound.h"
#else
class GDExtensionSound;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDGlobals
            : public virtual Object
             {
public: class Channel;

    private: static void removeChannels(HashMap<int32_t, Channel*>* channels, Player* player);

    public: static double pitch(Channel* channel);

    public: static void applyPitch(PlayerComposite* player, double pitch);


            
    public: GDGlobals();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDGlobals(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<HashMap<std::string, GDNode*>*> extensionNodes = {};

    public: virtual void registerExtensionNode(std::string name, GDNode* node);

                //@Throws(Exception.constructor)
            
    public: virtual GDNode* extensionNode(std::string name, Object* registry);
    public: GDNode* extensionNode(std::string name, const std::string& registry) { return JavaTemps().keep(extensionNode(name, JavaTemps().keep(JavaString::box(registry)))); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> GDNode* extensionNode(std::string name, BoxValue registry) { return JavaTemps().keep(extensionNode(name, JavaTemps().keep(JavaBoxes::toObject(registry)))); }
    public: template<typename BoxElement> GDNode* extensionNode(std::string name, JavaArray<BoxElement> registry) { return JavaTemps().keep(extensionNode(name, JavaTemps().keep(JavaBoxes::toObject(registry)))); }

    public: /*final*/JavaFin<HashMap<std::string, std::string>*> implicitStructureStrings = {};

    public: int32_t selectedLeaderboardIndex = {};

    public: std::string highScoresTitle = {};

    public: JavaArray<std::string> highScoresNameArray = {};

    public: JavaArray<int64_t> highScoresLongArray = {};
// Sound and music channels have separate identifiers and persist across scenes.
//inner= member=true isStatic=
public: class Channel
            : public virtual Object
             {

    public: JavaFin<GDGlobals*> outer = javaConstructingOuter<decltype(javaRaw(outer))>;
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Channel(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<PlayerComposite*> player = {};

    public: int32_t volume = {};

    public: double volumeFraction = {};

    public: bool paused = {};

    public: bool spatial = {};

    public: double x = {};

    public: double y = {};

    public: double z = {};

    public: void setVolume(int32_t volume);

public: Channel(PlayerComposite* player, int32_t volume);
public: void javaConstruct(PlayerComposite* player, int32_t volume);

};

            
    private: double masterVolume_ = {};

    private: double listenerX = {};

    private: double listenerY = {};

    private: double listenerZ = {};

    private: /*final*/JavaFin<HashMap<int32_t, JavaArray<double>>*> pendingSoundPositions = {};

    public: virtual void positionSound(int32_t index, double x, double y, double z);

    public: virtual void moveListener(double x, double y, double z);

    public: virtual double masterVolume();

    private: int32_t songShare = {};

    private: int32_t soundShare = {};

    private: /*final*/JavaFin<HashMap<PlayerComposite*, int32_t>*> songVolumes = {};

    public: virtual void setPlaybackVolume(PlayerComposite* player, int32_t requested);

    public: virtual void setSongVolume(PlayerComposite* player, int32_t requested);

    public: virtual int32_t songLevel(int32_t requested);

    public: virtual void setVolumeShares(int32_t songShare, int32_t soundShare);

    public: virtual void setMasterVolume(double value);

    public: /*final*/JavaFin<HashMap<int32_t, Channel*>*> soundChannels = {};

    public: /*final*/JavaFin<HashMap<int32_t, Channel*>*> musicChannels = {};

    private: /*final*/JavaFin<HashSet<Sound*>*> loadedSounds = {};

    private: /*final*/JavaFin<HashMap<std::string, Sound*>*> extensionSounds = {};

                //@Throws(Exception.constructor)
            
    public: virtual void playExtensionSound(std::string name);

                //@Throws(Exception.constructor)
            
    public: virtual void playExtensionSound(std::string name, int32_t volume);

                //@Throws(Exception.constructor)
            
    public: virtual PlayerComposite* prepareAudio(Sound* sound);

                //@Throws(Exception.constructor)
            
    /*protected*/ public: void includeLoadedAudio(BasicArrayList* sounds);

                //@Throws(Exception.constructor)
            
    public: virtual void unloadAllAudio(JavaArray<BasicArrayList*> channels);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    public: virtual void unloadAudio(Sound* sound);

    public: virtual bool musicPaused(int32_t index);

    public: virtual bool musicPlaying(int32_t index);

    public: virtual bool soundPaused(int32_t index);

    public: virtual bool soundStopped(int32_t index);

    private: /*final*/JavaFin<HashMap<int32_t, BasicArrayList*>*> extraChannels = {};

    public: virtual int32_t channelIndex(GDNode* expression, std::string argument);

    public: virtual BasicArrayList* channelList(JavaArray<BasicArrayList*> channels, int32_t index);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    public: virtual void stopSoundChannel(int32_t index);

                //@Throws(Exception.constructor)
            
    public: virtual void stopMusicChannel(int32_t index);

    public: virtual void trackSound(int32_t index, PlayerComposite* player, int32_t volume);

    public: virtual void trackMusic(int32_t index, PlayerComposite* player, int32_t volume);

    /*protected*/ public: /*final*/JavaFin<NullUtil*> nullUtil = {};

    /*protected*/ public: /*final*/JavaFin<ArrayUtil*> arrayUtil = {};

    /*protected*/ public: /*final*/JavaFin<GroupFactory*> groupFactory = {};

    /*protected*/ public: /*final*/JavaFin<CommonStrings*> commonStrings = {};

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDGLOBALS_H_COMPLETE
        #if __has_include(<java/util/HashMap.h>)
#include <java/util/HashMap.h>
#endif
#if __has_include(<java/util/HashSet.h>)
#include <java/util/HashSet.h>
#endif
#if __has_include(<javax/microedition/media/Control.h>)
#include <javax/microedition/media/Control.h>
#endif
#if __has_include(<javax/microedition/media/control/RateControl.h>)
#include <javax/microedition/media/control/RateControl.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDNode.h>)
#include <org/allbinary/game/layout/GDNode.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayListD.h>)
#include <org/allbinary/util/BasicArrayListD.h>
#endif
#if __has_include(<javax/microedition/media/Player.h>)
#include <javax/microedition/media/Player.h>
#endif

#if __has_include(<org/allbinary/media/audio/NoPlayer.h>)
#include <org/allbinary/media/audio/NoPlayer.h>
#endif
#if __has_include(<org/allbinary/media/audio/Sound.h>)
#include <org/allbinary/media/audio/Sound.h>
#endif
#if __has_include(<org/allbinary/media/audio/PlayerComposite.h>)
#include <org/allbinary/media/audio/PlayerComposite.h>
#endif
#if __has_include(<org/allbinary/game/identification/GroupFactory.h>)
#include <org/allbinary/game/identification/GroupFactory.h>
#endif
#if __has_include(<org/allbinary/logic/NullUtil.h>)
#include <org/allbinary/logic/NullUtil.h>
#endif
#if __has_include(<org/allbinary/string/CommonStrings.h>)
#include <org/allbinary/string/CommonStrings.h>
#endif
#if __has_include(<org/allbinary/util/ArrayUtil.h>)
#include <org/allbinary/util/ArrayUtil.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDExtensionSound.h")
#include "org/allbinary/game/canvas/GDExtensionSound.h"
#endif

        #endif
    

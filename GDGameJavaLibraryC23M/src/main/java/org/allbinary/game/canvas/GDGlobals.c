// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDGlobals.h"
#include "javax/microedition/media/Control.h"
#include "javax/microedition/media/control/RateControl.h"
#include "org/allbinary/game/layout/GDNode.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "javax/microedition/media/Player.h"
#include "org/allbinary/media/audio/NoPlayer.h"
#include "org/allbinary/media/audio/Sound.h"
#include "org/allbinary/media/audio/PlayerComposite.h"
#include "org/allbinary/game/identification/GroupFactory.h"
#include "org/allbinary/logic/NullUtil.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/util/ArrayUtil.h"
#if __has_include("org/allbinary/game/canvas/GDExtensionSound.h")
#include "org/allbinary/game/canvas/GDExtensionSound.h"
#endif
#if __has_include("org/allbinary/game/canvas/Field.h")
#include "org/allbinary/game/canvas/Field.h"
#endif
#if __has_include("javax/microedition/media/Field.h")
#include "javax/microedition/media/Field.h"
#endif
#if __has_include("javax/microedition/media/control/Field.h")
#include "javax/microedition/media/control/Field.h"
#endif
#if __has_include("org/allbinary/game/layout/Field.h")
#include "org/allbinary/game/layout/Field.h"
#endif
#if __has_include("org/allbinary/util/Field.h")
#include "org/allbinary/util/Field.h"
#endif
#if __has_include("org/allbinary/util/Field.h")
#include "org/allbinary/util/Field.h"
#endif
#if __has_include("javax/microedition/media/Field.h")
#include "javax/microedition/media/Field.h"
#endif
#if __has_include("org/allbinary/media/audio/Field.h")
#include "org/allbinary/media/audio/Field.h"
#endif
#if __has_include("org/allbinary/media/audio/Field.h")
#include "org/allbinary/media/audio/Field.h"
#endif
#if __has_include("org/allbinary/media/audio/Field.h")
#include "org/allbinary/media/audio/Field.h"
#endif
#if __has_include("org/allbinary/media/audio/Field.h")
#include "org/allbinary/media/audio/Field.h"
#endif
#if __has_include("org/allbinary/game/identification/Field.h")
#include "org/allbinary/game/identification/Field.h"
#endif
#if __has_include("org/allbinary/logic/Field.h")
#include "org/allbinary/logic/Field.h"
#endif
#if __has_include("org/allbinary/string/Field.h")
#include "org/allbinary/string/Field.h"
#endif
#if __has_include("org/allbinary/util/Field.h")
#include "org/allbinary/util/Field.h"
#endif
#if __has_include("java/util/Field.h")
#include "java/util/Field.h"
#elif __has_include("java/io/Field.h")
#include "java/io/Field.h"
#elif __has_include("java/lang/reflect/Field.h")
#include "java/lang/reflect/Field.h"
#elif __has_include("java/net/Field.h")
#include "java/net/Field.h"
#endif
#if __has_include("org/allbinary/game/canvas/Class.h")
#include "org/allbinary/game/canvas/Class.h"
#endif
#if __has_include("javax/microedition/media/Class.h")
#include "javax/microedition/media/Class.h"
#endif
#if __has_include("javax/microedition/media/control/Class.h")
#include "javax/microedition/media/control/Class.h"
#endif
#if __has_include("org/allbinary/game/layout/Class.h")
#include "org/allbinary/game/layout/Class.h"
#endif
#if __has_include("org/allbinary/util/Class.h")
#include "org/allbinary/util/Class.h"
#endif
#if __has_include("org/allbinary/util/Class.h")
#include "org/allbinary/util/Class.h"
#endif
#if __has_include("javax/microedition/media/Class.h")
#include "javax/microedition/media/Class.h"
#endif
#if __has_include("org/allbinary/media/audio/Class.h")
#include "org/allbinary/media/audio/Class.h"
#endif
#if __has_include("org/allbinary/media/audio/Class.h")
#include "org/allbinary/media/audio/Class.h"
#endif
#if __has_include("org/allbinary/media/audio/Class.h")
#include "org/allbinary/media/audio/Class.h"
#endif
#if __has_include("org/allbinary/media/audio/Class.h")
#include "org/allbinary/media/audio/Class.h"
#endif
#if __has_include("org/allbinary/game/identification/Class.h")
#include "org/allbinary/game/identification/Class.h"
#endif
#if __has_include("org/allbinary/logic/Class.h")
#include "org/allbinary/logic/Class.h"
#endif
#if __has_include("org/allbinary/string/Class.h")
#include "org/allbinary/string/Class.h"
#endif
#if __has_include("org/allbinary/util/Class.h")
#include "org/allbinary/util/Class.h"
#endif
#if __has_include("java/lang/Class.h")
#include "java/lang/Class.h"
#endif


    
    
JAVA_REFS_OF(GDGlobals, nullptr, JAVA_FIELD_OFFSET(GDGlobals, extensionNodes), JAVA_FIELD_OFFSET(GDGlobals, implicitStructureStrings), JAVA_FIELD_OFFSET(GDGlobals, selectedLeaderboardIndex), JAVA_FIELD_OFFSET(GDGlobals, highScoresTitle), JAVA_FIELD_OFFSET(GDGlobals, highScoresNameArray), JAVA_FIELD_OFFSET(GDGlobals, highScoresLongArray), JAVA_FIELD_OFFSET(GDGlobals, masterVolume), JAVA_FIELD_OFFSET(GDGlobals, listenerX), JAVA_FIELD_OFFSET(GDGlobals, listenerY), JAVA_FIELD_OFFSET(GDGlobals, listenerZ), JAVA_FIELD_OFFSET(GDGlobals, pendingSoundPositions), JAVA_FIELD_OFFSET(GDGlobals, songShare), JAVA_FIELD_OFFSET(GDGlobals, soundShare), JAVA_FIELD_OFFSET(GDGlobals, songVolumes), JAVA_FIELD_OFFSET(GDGlobals, soundChannels), JAVA_FIELD_OFFSET(GDGlobals, musicChannels), JAVA_FIELD_OFFSET(GDGlobals, loadedSounds), JAVA_FIELD_OFFSET(GDGlobals, extensionSounds), JAVA_FIELD_OFFSET(GDGlobals, extraChannels), JAVA_FIELD_OFFSET(GDGlobals, nullUtil), JAVA_FIELD_OFFSET(GDGlobals, arrayUtil), JAVA_FIELD_OFFSET(GDGlobals, groupFactory), JAVA_FIELD_OFFSET(GDGlobals, commonStrings), -1);

















static void GDGlobals_removeChannels(HashMap* channels, Player* player);














static void GDGlobals_staticInitBody(void) {
}

void GDGlobals_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDGlobals", GDGlobals_staticInitBody);
}

void GDGlobals_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGlobals", nullptr);
    java_register_class_name("GDGlobals", "org.allbinary.game.canvas.GDGlobals");
    java_register_method("GDGlobals", "<new>", (void*) GDGlobals_new);
    java_register_method("GDGlobals", "registerExtensionNode", (void*) GDGlobals_registerExtensionNode);
    java_register_method("GDGlobals", "registerExtensionNode(String|GDNode|)", (void*) GDGlobals_registerExtensionNode);
    java_register_method("GDGlobals", "registerExtensionNode@3", (void*) GDGlobals_registerExtensionNode);
    java_register_method("GDGlobals", "extensionNode", (void*) GDGlobals_extensionNode);
    java_register_method("GDGlobals", "extensionNode(String|Any|)", (void*) GDGlobals_extensionNode);
    java_register_method("GDGlobals", "extensionNode@3", (void*) GDGlobals_extensionNode);
    java_register_method("GDGlobals", "positionSound", (void*) GDGlobals_positionSound);
    java_register_method("GDGlobals", "positionSound(int|double|double|double|)", (void*) GDGlobals_positionSound);
    java_register_method("GDGlobals", "positionSound@5", (void*) GDGlobals_positionSound);
    java_register_method("GDGlobals", "moveListener", (void*) GDGlobals_moveListener);
    java_register_method("GDGlobals", "moveListener(double|double|double|)", (void*) GDGlobals_moveListener);
    java_register_method("GDGlobals", "moveListener@4", (void*) GDGlobals_moveListener);
    java_register_method("GDGlobals", "masterVolume", (void*) GDGlobals_masterVolume);
    java_register_method("GDGlobals", "masterVolume()", (void*) GDGlobals_masterVolume);
    java_register_method("GDGlobals", "masterVolume@1", (void*) GDGlobals_masterVolume);
    java_register_method("GDGlobals", "setPlaybackVolume", (void*) GDGlobals_setPlaybackVolume);
    java_register_method("GDGlobals", "setPlaybackVolume(PlayerComposite|int|)", (void*) GDGlobals_setPlaybackVolume);
    java_register_method("GDGlobals", "setPlaybackVolume@3", (void*) GDGlobals_setPlaybackVolume);
    java_register_method("GDGlobals", "setSongVolume", (void*) GDGlobals_setSongVolume);
    java_register_method("GDGlobals", "setSongVolume(PlayerComposite|int|)", (void*) GDGlobals_setSongVolume);
    java_register_method("GDGlobals", "setSongVolume@3", (void*) GDGlobals_setSongVolume);
    java_register_method("GDGlobals", "songLevel", (void*) GDGlobals_songLevel);
    java_register_method("GDGlobals", "songLevel(int|)", (void*) GDGlobals_songLevel);
    java_register_method("GDGlobals", "songLevel@2", (void*) GDGlobals_songLevel);
    java_register_method("GDGlobals", "setVolumeShares", (void*) GDGlobals_setVolumeShares);
    java_register_method("GDGlobals", "setVolumeShares(int|int|)", (void*) GDGlobals_setVolumeShares);
    java_register_method("GDGlobals", "setVolumeShares@3", (void*) GDGlobals_setVolumeShares);
    java_register_method("GDGlobals", "setMasterVolume", (void*) GDGlobals_setMasterVolume);
    java_register_method("GDGlobals", "setMasterVolume(double|)", (void*) GDGlobals_setMasterVolume);
    java_register_method("GDGlobals", "setMasterVolume@2", (void*) GDGlobals_setMasterVolume);
    java_register_method("GDGlobals", "playExtensionSound", (void*) GDGlobals_playExtensionSound2);
    java_register_method("GDGlobals", "playExtensionSound(String|)", (void*) GDGlobals_playExtensionSound2);
    java_register_method("GDGlobals", "playExtensionSound@2", (void*) GDGlobals_playExtensionSound2);
    java_register_method("GDGlobals", "playExtensionSound(String|int|)", (void*) GDGlobals_playExtensionSound3);
    java_register_method("GDGlobals", "playExtensionSound@3", (void*) GDGlobals_playExtensionSound3);
    java_register_method("GDGlobals", "prepareAudio", (void*) GDGlobals_prepareAudio);
    java_register_method("GDGlobals", "prepareAudio(Sound|)", (void*) GDGlobals_prepareAudio);
    java_register_method("GDGlobals", "prepareAudio@2", (void*) GDGlobals_prepareAudio);
    java_register_method("GDGlobals", "includeLoadedAudio", (void*) GDGlobals_includeLoadedAudio);
    java_register_method("GDGlobals", "includeLoadedAudio(BasicArrayList|)", (void*) GDGlobals_includeLoadedAudio);
    java_register_method("GDGlobals", "includeLoadedAudio@2", (void*) GDGlobals_includeLoadedAudio);
    java_register_method("GDGlobals", "unloadAllAudio", (void*) GDGlobals_unloadAllAudio);
    java_register_method("GDGlobals", "unloadAllAudio(BasicArrayList[]|)", (void*) GDGlobals_unloadAllAudio);
    java_register_method("GDGlobals", "unloadAllAudio@2", (void*) GDGlobals_unloadAllAudio);
    java_register_method("GDGlobals", "unloadAudio", (void*) GDGlobals_unloadAudio);
    java_register_method("GDGlobals", "unloadAudio(Sound|)", (void*) GDGlobals_unloadAudio);
    java_register_method("GDGlobals", "unloadAudio@2", (void*) GDGlobals_unloadAudio);
    java_register_method("GDGlobals", "musicPaused", (void*) GDGlobals_musicPaused);
    java_register_method("GDGlobals", "musicPaused(int|)", (void*) GDGlobals_musicPaused);
    java_register_method("GDGlobals", "musicPaused@2", (void*) GDGlobals_musicPaused);
    java_register_method("GDGlobals", "musicPlaying", (void*) GDGlobals_musicPlaying);
    java_register_method("GDGlobals", "musicPlaying(int|)", (void*) GDGlobals_musicPlaying);
    java_register_method("GDGlobals", "musicPlaying@2", (void*) GDGlobals_musicPlaying);
    java_register_method("GDGlobals", "soundPaused", (void*) GDGlobals_soundPaused);
    java_register_method("GDGlobals", "soundPaused(int|)", (void*) GDGlobals_soundPaused);
    java_register_method("GDGlobals", "soundPaused@2", (void*) GDGlobals_soundPaused);
    java_register_method("GDGlobals", "soundStopped", (void*) GDGlobals_soundStopped);
    java_register_method("GDGlobals", "soundStopped(int|)", (void*) GDGlobals_soundStopped);
    java_register_method("GDGlobals", "soundStopped@2", (void*) GDGlobals_soundStopped);
    java_register_method("GDGlobals", "channelIndex", (void*) GDGlobals_channelIndex);
    java_register_method("GDGlobals", "channelIndex(GDNode|String|)", (void*) GDGlobals_channelIndex);
    java_register_method("GDGlobals", "channelIndex@3", (void*) GDGlobals_channelIndex);
    java_register_method("GDGlobals", "channelList", (void*) GDGlobals_channelList);
    java_register_method("GDGlobals", "channelList(BasicArrayList[]|int|)", (void*) GDGlobals_channelList);
    java_register_method("GDGlobals", "channelList@3", (void*) GDGlobals_channelList);
    java_register_method("GDGlobals", "stopSoundChannel", (void*) GDGlobals_stopSoundChannel);
    java_register_method("GDGlobals", "stopSoundChannel(int|)", (void*) GDGlobals_stopSoundChannel);
    java_register_method("GDGlobals", "stopSoundChannel@2", (void*) GDGlobals_stopSoundChannel);
    java_register_method("GDGlobals", "stopMusicChannel", (void*) GDGlobals_stopMusicChannel);
    java_register_method("GDGlobals", "stopMusicChannel(int|)", (void*) GDGlobals_stopMusicChannel);
    java_register_method("GDGlobals", "stopMusicChannel@2", (void*) GDGlobals_stopMusicChannel);
    java_register_method("GDGlobals", "trackSound", (void*) GDGlobals_trackSound);
    java_register_method("GDGlobals", "trackSound(int|PlayerComposite|int|)", (void*) GDGlobals_trackSound);
    java_register_method("GDGlobals", "trackSound@4", (void*) GDGlobals_trackSound);
    java_register_method("GDGlobals", "trackMusic", (void*) GDGlobals_trackMusic);
    java_register_method("GDGlobals", "trackMusic(int|PlayerComposite|int|)", (void*) GDGlobals_trackMusic);
    java_register_method("GDGlobals", "trackMusic@4", (void*) GDGlobals_trackMusic);
    registered = true;
}

static void GDGlobals_initFields(GDGlobals* this) {
    J_S(J_SET(this->extensionNodes, J_X(HashMap_new())));
    J_S(J_SET(this->implicitStructureStrings, J_X(HashMap_new())));
    
    J_S(J_SET(this->highScoresTitle, ""));
    J_S(J_SET(this->highScoresNameArray, J_X(JAVA_ARRAY_NEW(const char*, 0))));
    J_S(J_SET(this->highScoresLongArray, J_X(JAVA_ARRAY_NEW(int64_t, 0))));
    J_S(J_SET(this->masterVolume, 100.0));
    
    
    
    J_S(J_SET(this->pendingSoundPositions, J_X(HashMap_new())));
    J_S(J_SET(this->songShare, 100));
    J_S(J_SET(this->soundShare, 100));
    J_S(J_SET(this->songVolumes, J_X(HashMap_new())));
    J_S(J_SET(this->soundChannels, J_X(HashMap_new())));
    J_S(J_SET(this->musicChannels, J_X(HashMap_new())));
    J_S(J_SET(this->loadedSounds, J_X(HashSet_new())));
    J_S(J_SET(this->extensionSounds, J_X(HashMap_new())));
    J_S(J_SET(this->extraChannels, J_X(HashMap_new())));
    J_S(J_SET(this->nullUtil, J_X(NullUtil_getInstance())));
    J_S(J_SET(this->arrayUtil, J_X(ArrayUtil_getInstance())));
    J_S(J_SET(this->groupFactory, J_X(GroupFactory_getInstance())));
    J_S(J_SET(this->commonStrings, J_X(CommonStrings_getInstance())));
}

void GDGlobals_init(GDGlobals* this) {
    GDGlobals_register();
    GDGlobals_staticInit();
    GDGlobals_initFields(this);
}

GDGlobals* GDGlobals_new(void) {
    GDGlobals* this = JAVA_NEW(GDGlobals);
    GDGlobals_init(this);
    return this;
}


void GDGlobals_registerExtensionNode(GDGlobals* this, const char* name, GDNode* node) {
        if (node != nullptr) {
            J_S(HashMap_put(J_F(this->extensionNodes), name, node));
        }
}


// throws Exception
GDNode* GDGlobals_extensionNode(GDGlobals* this, const char* name, void* registry) {
        if (J_X(HashMap_containsKey(J_F(this->extensionNodes), name))) {
            return J_X(J_X(HashMap_get(J_F(this->extensionNodes), name)));
        }
        return J_X(J_X(((GDNode*) J_X(Field_get(J_X(Class_getField(J_X(java_class_of(registry)), name)), registry)))));
}


void GDGlobals_positionSound(GDGlobals* this, int32_t index, double x, double y, double z) {
        J_VAR(GDGlobals_Channel*, sound, J_X(HashMap_get(J_F(this->soundChannels), JAVA_BOX(index))));
        if (sound == nullptr) {
            J_S(HashMap_put(J_F(this->pendingSoundPositions), index, J_X(((double*) JAVA_ARRAY_FROM(double, 3, (double[]){ x, y, z })))));
            return;
        }
        J_S(J_SET(sound->spatial, true));
        J_S(J_SET(sound->x, x));
        J_S(J_SET(sound->y, y));
        J_S(J_SET(sound->z, z));
        J_S(({ void* c23_receiver = (void*) (sound); ((typeof(&GDGlobals_Channel_setVolume)) java_virtual_method(c23_receiver, "setVolume", "setVolume(int|)", (void*) &GDGlobals_Channel_setVolume))(c23_receiver, J_F(sound->volume)); }));
}


void GDGlobals_moveListener(GDGlobals* this, double x, double y, double z) {
        if (J_X(J_X(J_X(J_F(this->listenerX) == x) && J_X(J_F(this->listenerY) == y)) && J_X(J_F(this->listenerZ) == z))) {
            return;
        }
        J_S(J_SET(this->listenerX, x));
        J_S(J_SET(this->listenerY, y));
        J_S(J_SET(this->listenerZ, z));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(HashMap_values(J_F(this->soundChannels)))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGlobals_Channel*, sound, java_iterator_7 == nullptr ? J_F(((GDGlobals_Channel**) java_iterable_7)[java_index_7]) : (GDGlobals_Channel*) java_iterator_next(java_iterator_7));
            if (J_F(sound->spatial)) {
                J_S(({ void* c23_receiver = (void*) (sound); ((typeof(&GDGlobals_Channel_setVolume)) java_virtual_method(c23_receiver, "setVolume", "setVolume(int|)", (void*) &GDGlobals_Channel_setVolume))(c23_receiver, J_F(sound->volume)); }));
            }
            }
        }
}


double GDGlobals_masterVolume(GDGlobals* this) {
        return J_X(J_F(this->masterVolume));
}


void GDGlobals_setPlaybackVolume(GDGlobals* this, PlayerComposite* player, int32_t requested) {
        int32_t share = J_X(J_X((J_X(HashMap_containsKey(J_F(this->songVolumes), player)) ? J_F(this->songShare) : J_F(this->soundShare))));
        int32_t level = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(J_X(J_X(J_X(((double) requested) * J_F(this->masterVolume)) / 100.0) * ((double) share)) / 100.0))))));
        J_S(({ void* c23_receiver = (void*) (player); ((typeof(&PlayerComposite_setVolume)) java_virtual_method(c23_receiver, "setVolume", "setVolume(int|int|)", (void*) &PlayerComposite_setVolume))(c23_receiver, level, level); }));
}


void GDGlobals_setSongVolume(GDGlobals* this, PlayerComposite* player, int32_t requested) {
        J_S(HashMap_put(J_F(this->songVolumes), player, requested));
        J_S(((typeof(&GDGlobals_setPlaybackVolume)) java_virtual_method(this, "setPlaybackVolume", "setPlaybackVolume(PlayerComposite|int|)", (void*) &GDGlobals_setPlaybackVolume))(this, player, requested));
}


int32_t GDGlobals_songLevel(GDGlobals* this, int32_t requested) {
        return J_X(J_X(J_X(requested * J_F(this->songShare)) / 100));
}


void GDGlobals_setVolumeShares(GDGlobals* this, int32_t songShare, int32_t soundShare) {
        if (J_X(J_X(J_F(this->songShare) == songShare) && J_X(J_F(this->soundShare) == soundShare))) {
            return;
        }
        J_S(J_SET(this->songShare, songShare));
        J_S(J_SET(this->soundShare, soundShare));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(HashMap_keySet(J_F(this->songVolumes)))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(PlayerComposite*, player, java_iterator_7 == nullptr ? J_F(((PlayerComposite**) java_iterable_7)[java_index_7]) : (PlayerComposite*) java_iterator_next(java_iterator_7));
            J_S(((typeof(&GDGlobals_setPlaybackVolume)) java_virtual_method(this, "setPlaybackVolume", "setPlaybackVolume(PlayerComposite|int|)", (void*) &GDGlobals_setPlaybackVolume))(this, player, J_X(((int32_t) java_unbox_int64_nullable(J_X(HashMap_get(J_F(this->songVolumes), player)))))));
            }
        }
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(HashMap_values(J_F(this->soundChannels)))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGlobals_Channel*, channel, java_iterator_7 == nullptr ? J_F(((GDGlobals_Channel**) java_iterable_7)[java_index_7]) : (GDGlobals_Channel*) java_iterator_next(java_iterator_7));
            J_S(({ void* c23_receiver = (void*) (channel); ((typeof(&GDGlobals_Channel_setVolume)) java_virtual_method(c23_receiver, "setVolume", "setVolume(int|)", (void*) &GDGlobals_Channel_setVolume))(c23_receiver, J_F(channel->volume)); }));
            }
        }
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(HashMap_values(J_F(this->musicChannels)))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGlobals_Channel*, channel, java_iterator_7 == nullptr ? J_F(((GDGlobals_Channel**) java_iterable_7)[java_index_7]) : (GDGlobals_Channel*) java_iterator_next(java_iterator_7));
            J_S(({ void* c23_receiver = (void*) (channel); ((typeof(&GDGlobals_Channel_setVolume)) java_virtual_method(c23_receiver, "setVolume", "setVolume(int|)", (void*) &GDGlobals_Channel_setVolume))(c23_receiver, J_F(channel->volume)); }));
            }
        }
}


void GDGlobals_setMasterVolume(GDGlobals* this, double value) {
        J_S(J_SET(this->masterVolume, J_X(JAVA_MAX(0, J_X(JAVA_MIN(100, value))))));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(HashMap_values(J_F(this->soundChannels)))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGlobals_Channel*, channel, java_iterator_7 == nullptr ? J_F(((GDGlobals_Channel**) java_iterable_7)[java_index_7]) : (GDGlobals_Channel*) java_iterator_next(java_iterator_7));
            J_S(({ void* c23_receiver = (void*) (channel); ((typeof(&GDGlobals_Channel_setVolume)) java_virtual_method(c23_receiver, "setVolume", "setVolume(int|)", (void*) &GDGlobals_Channel_setVolume))(c23_receiver, J_F(channel->volume)); }));
            }
        }
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(HashMap_values(J_F(this->musicChannels)))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGlobals_Channel*, channel, java_iterator_7 == nullptr ? J_F(((GDGlobals_Channel**) java_iterable_7)[java_index_7]) : (GDGlobals_Channel*) java_iterator_next(java_iterator_7));
            J_S(({ void* c23_receiver = (void*) (channel); ((typeof(&GDGlobals_Channel_setVolume)) java_virtual_method(c23_receiver, "setVolume", "setVolume(int|)", (void*) &GDGlobals_Channel_setVolume))(c23_receiver, J_F(channel->volume)); }));
            }
        }
}


// throws Exception
void GDGlobals_playExtensionSound2(GDGlobals* this, const char* name) {
        J_S(((typeof(&GDGlobals_playExtensionSound3)) java_virtual_method(this, "playExtensionSound@3", "playExtensionSound(String|int|)", (void*) &GDGlobals_playExtensionSound3))(this, name, 100));
}


// throws Exception
// Java overloaded method: C needs a different name
void GDGlobals_playExtensionSound3(GDGlobals* this, const char* name, int32_t volume) {
        if (J_X(J_X(J_X(J_X(!J_X(java_string_endsWith(name, ".wav"))) || J_X((strstr(name, "/") != nullptr))) || J_X((strstr(name, "\\") != nullptr))) || J_X((strstr(name, "..") != nullptr)))) {
            java_throw(J_X(java_exception_new("IllegalArgumentException", "Expected a packaged WAV resource")));
        }
        if (J_X(!J_X(HashMap_containsKey(J_F(this->extensionSounds), name)))) {
            J_S(HashMap_put(J_F(this->extensionSounds), name, J_X(GDExtensionSound_new(name))));
        }
        J_VAR(PlayerComposite*, player, J_X(((typeof(&GDGlobals_prepareAudio)) java_virtual_method(this, "prepareAudio", "prepareAudio(Sound|)", (void*) &GDGlobals_prepareAudio))(this, J_X(HashMap_get(J_F(this->extensionSounds), name)))));
        J_S(((typeof(&GDGlobals_setPlaybackVolume)) java_virtual_method(this, "setPlaybackVolume", "setPlaybackVolume(PlayerComposite|int|)", (void*) &GDGlobals_setPlaybackVolume))(this, player, volume));
        J_S(({ void* c23_receiver = (void*) (player); ((typeof(&PlayerComposite_start)) java_virtual_method(c23_receiver, "start", "start()", (void*) &PlayerComposite_start))(c23_receiver); }));
}


// throws Exception
PlayerComposite* GDGlobals_prepareAudio(GDGlobals* this, Sound* sound) {
        J_S(HashSet_add(J_F(this->loadedSounds), sound));
        if (J_X(J_X(({ void* c23_receiver = (void*) (sound); ((typeof(&Sound_getPlayerP)) java_virtual_method(c23_receiver, "getPlayerP", "getPlayerP()", (void*) &Sound_getPlayerP))(c23_receiver); })) == J_LS(NoPlayer_staticInit(), NoPlayer_NO_PLAYER))) {
            J_S(({ void* c23_receiver = (void*) (sound); ((typeof(&Sound_initMethod)) java_virtual_method(c23_receiver, "init", "init()", (void*) &Sound_initMethod))(c23_receiver); }));
        }
        return J_X(J_X(((PlayerComposite*) J_X(({ void* c23_receiver = (void*) (sound); ((typeof(&Sound_getPlayerP)) java_virtual_method(c23_receiver, "getPlayerP", "getPlayerP()", (void*) &Sound_getPlayerP))(c23_receiver); })))));
}


// throws Exception
void GDGlobals_includeLoadedAudio(GDGlobals* this, BasicArrayList* sounds) {
        for (int32_t i = 0; J_X(i < J_X(({ void* c23_receiver = (void*) (sounds); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); i++) {
            J_S(HashSet_add(J_F(this->loadedSounds), J_X(((Sound*) J_X(({ void* c23_receiver = (void*) (sounds); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); }))))));
        }
}


// throws Exception
void GDGlobals_unloadAllAudio(GDGlobals* this, BasicArrayList** channels) {
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(HashSet_new(J_F(this->loadedSounds)))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(Sound*, sound, java_iterator_7 == nullptr ? J_F(((Sound**) java_iterable_7)[java_index_7]) : (Sound*) java_iterator_next(java_iterator_7));
            J_S(((typeof(&GDGlobals_unloadAudio)) java_virtual_method(this, "unloadAudio", "unloadAudio(Sound|)", (void*) &GDGlobals_unloadAudio))(this, sound));
            }
        }
        J_S(HashMap_clear(J_F(this->musicChannels)));
        J_S(HashMap_clear(J_F(this->pendingSoundPositions)));
        J_S(HashMap_clear(J_F(this->soundChannels)));
        J_S(HashMap_clear(J_F(this->extraChannels)));
        {
            J_VAR(void*, java_iterable_7, (void*) (channels));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(BasicArrayList*, list, java_iterator_7 == nullptr ? J_F(((BasicArrayList**) java_iterable_7)[java_index_7]) : (BasicArrayList*) java_iterator_next(java_iterator_7));
            if (list != nullptr) {
                J_S(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); }));
            }
            }
        }
}


static void GDGlobals_removeChannels(HashMap* channels, Player* player) {
    GDGlobals_staticInit();
        J_VAR(HashSet*, matching, J_X(HashSet_new()));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(HashMap_keySet(channels))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                int32_t index = J_X(java_iterator_7 == nullptr ? J_F(((int32_t*) java_iterable_7)[java_index_7]) : (int32_t) java_unbox_int64_nullable(java_iterator_next(java_iterator_7)));
            if (J_X(J_L((J_X(((GDGlobals_Channel*) J_X(HashMap_get(channels, JAVA_BOX(index))))))->player) == player)) {
                J_S(HashSet_add(matching, index));
            }
            }
        }
        {
            J_VAR(void*, java_iterable_7, (void*) (matching));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                int32_t index = J_X(java_iterator_7 == nullptr ? J_F(((int32_t*) java_iterable_7)[java_index_7]) : (int32_t) java_unbox_int64_nullable(java_iterator_next(java_iterator_7)));
            J_S(HashMap_remove(channels, JAVA_BOX(index)));
            }
        }
}


// throws Exception
void GDGlobals_unloadAudio(GDGlobals* this, Sound* sound) {
        J_S(HashSet_remove(J_F(this->loadedSounds), sound));
        if (J_X(J_X(({ void* c23_receiver = (void*) (sound); ((typeof(&Sound_getPlayerP)) java_virtual_method(c23_receiver, "getPlayerP", "getPlayerP()", (void*) &Sound_getPlayerP))(c23_receiver); })) == J_LS(NoPlayer_staticInit(), NoPlayer_NO_PLAYER))) {
            return;
        }
        J_VAR(Player*, player, J_X(({ void* c23_receiver = (void*) (sound); ((typeof(&Sound_getPlayerP)) java_virtual_method(c23_receiver, "getPlayerP", "getPlayerP()", (void*) &Sound_getPlayerP))(c23_receiver); })));
        J_S(GDGlobals_removeChannels(J_F(this->soundChannels), player));
        J_S(GDGlobals_removeChannels(J_F(this->musicChannels), player));
        J_S(HashMap_remove(J_F(this->songVolumes), player));
        J_S(Player_stop(player));
        J_S(Player_deallocate(player));
        J_S(Player_close(player));
        J_S(({ void* c23_receiver = (void*) (sound); ((typeof(&Sound_setPlayerP)) java_virtual_method(c23_receiver, "setPlayerP", "setPlayerP(Player|)", (void*) &Sound_setPlayerP))(c23_receiver, J_LS(NoPlayer_staticInit(), NoPlayer_NO_PLAYER)); }));
}


bool GDGlobals_musicPaused(GDGlobals* this, int32_t index) {
        J_VAR(GDGlobals_Channel*, music, J_X(HashMap_get(J_F(this->musicChannels), JAVA_BOX(index))));
        return J_X(J_X(music != nullptr && J_F(music->paused)));
}


bool GDGlobals_musicPlaying(GDGlobals* this, int32_t index) {
        J_VAR(GDGlobals_Channel*, music, J_X(HashMap_get(J_F(this->musicChannels), JAVA_BOX(index))));
        return J_X(J_X(J_X(music != nullptr && J_X(!J_F(music->paused))) && J_X(J_X(({ void* c23_receiver = (void*) (J_F(music->player)); ((typeof(&PlayerComposite_getState)) java_virtual_method(c23_receiver, "getState", "getState()", (void*) &PlayerComposite_getState))(c23_receiver); })) == J_LS(Player_staticInit(), Player_STARTED))));
}


bool GDGlobals_soundPaused(GDGlobals* this, int32_t index) {
        J_VAR(GDGlobals_Channel*, channel, J_X(HashMap_get(J_F(this->soundChannels), JAVA_BOX(index))));
        return J_X(J_X(channel != nullptr && J_F(channel->paused)));
}


bool GDGlobals_soundStopped(GDGlobals* this, int32_t index) {
        J_VAR(GDGlobals_Channel*, channel, J_X(HashMap_get(J_F(this->soundChannels), JAVA_BOX(index))));
        if (channel == nullptr) {
            return true;
        }
        if (J_F(channel->paused)) {
            return false;
        }
        int32_t state = J_X(J_X(({ void* c23_receiver = (void*) (J_F(channel->player)); ((typeof(&PlayerComposite_getState)) java_virtual_method(c23_receiver, "getState", "getState()", (void*) &PlayerComposite_getState))(c23_receiver); })));
        return J_X(J_X(J_X(state == J_LS(Player_staticInit(), Player_PREFETCHED)) || J_X(state == J_LS(Player_staticInit(), Player_CLOSED))));
}


int32_t GDGlobals_channelIndex(GDGlobals* this, GDNode* expression, const char* argument) {
        J_VAR(void**, objects, J_X(((void**) JAVA_ARRAY_FROM(void*, 2, (void*[]){ JAVA_BOX(""), JAVA_BOX(argument) }))));
        J_S(({ void* c23_receiver = (void*) (expression); ((typeof(&GDNode_processExtensionParams)) java_virtual_method(c23_receiver, "processExtensionParams", "processExtensionParams(Any[]|int[]|long[]|float[]|)", (void*) &GDNode_processExtensionParams))(c23_receiver, objects, J_X(JAVA_ARRAY_NEW(int32_t, 2)), J_X(JAVA_ARRAY_NEW(int64_t, 2)), J_X(JAVA_ARRAY_NEW(float, 2))); }));
        return J_X(J_X(Number_intValue((J_X(((Number*) J_X(({ void* c23_receiver = (void*) (expression); ((typeof(&GDNode_getReturnValue)) java_virtual_method(c23_receiver, "getReturnValue", "getReturnValue()", (void*) &GDNode_getReturnValue))(c23_receiver); }))))))));
}


BasicArrayList* GDGlobals_channelList(GDGlobals* this, BasicArrayList** channels, int32_t index) {
        if (J_X(index >= 0 && J_X(index < J_X(java_array_length(channels))))) {
            return J_X(J_F((*JAVA_AT(channels, index))));
        }
        if (index < 0) {
            java_throw(J_X(java_exception_new("IllegalArgumentException", J_X(java_concat("Negative channel ", java_string_of(index))))));
        }
        if (J_X(!J_X(HashMap_containsKey(J_F(this->extraChannels), JAVA_BOX(index))))) {
            J_S(HashMap_put(J_F(this->extraChannels), index, J_X(BasicArrayListD_new())));
        }
        return J_X(J_X(HashMap_get(J_F(this->extraChannels), JAVA_BOX(index))));
}


// throws Exception
void GDGlobals_stopSoundChannel(GDGlobals* this, int32_t index) {
        J_VAR(GDGlobals_Channel*, channel, J_X(HashMap_remove(J_F(this->soundChannels), JAVA_BOX(index))));
        if (channel != nullptr) {
            J_S(({ void* c23_receiver = (void*) (J_F(channel->player)); ((typeof(&PlayerComposite_stop)) java_virtual_method(c23_receiver, "stop", "stop()", (void*) &PlayerComposite_stop))(c23_receiver); }));
        }
}


// throws Exception
void GDGlobals_stopMusicChannel(GDGlobals* this, int32_t index) {
        J_VAR(GDGlobals_Channel*, channel, J_X(HashMap_remove(J_F(this->musicChannels), JAVA_BOX(index))));
        if (channel != nullptr) {
            J_S(({ void* c23_receiver = (void*) (J_F(channel->player)); ((typeof(&PlayerComposite_stop)) java_virtual_method(c23_receiver, "stop", "stop()", (void*) &PlayerComposite_stop))(c23_receiver); }));
        }
}


double GDGlobals_pitch(GDGlobals_Channel* channel) {
    GDGlobals_staticInit();
        if (channel == nullptr) {
            return 1.0;
        }
        J_VAR(Control*, control, J_X(({ void* c23_receiver = (void*) (J_F(channel->player)); ((typeof(&PlayerComposite_getControl)) java_virtual_method(c23_receiver, "getControl", "getControl(String|)", (void*) &PlayerComposite_getControl))(c23_receiver, "RateControl"); })));
        if (J_X(java_instanceof(control, "RateControl"))) {
            return J_X(J_X(((double) J_X(RateControl_getRate((((RateControl*) control))))) / 100000.0));
        }
        return 1.0;
}


void GDGlobals_applyPitch(PlayerComposite* player, double pitch) {
    GDGlobals_staticInit();
        J_VAR(Control*, control, J_X(({ void* c23_receiver = (void*) (player); ((typeof(&PlayerComposite_getControl)) java_virtual_method(c23_receiver, "getControl", "getControl(String|)", (void*) &PlayerComposite_getControl))(c23_receiver, "RateControl"); })));
        if (J_X(java_instanceof(control, "RateControl"))) {
            J_S(RateControl_setRate((((RateControl*) control)), J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(J_X(JAVA_MAX(0.5, J_X(JAVA_MIN(4, pitch)))) * 100000)))))));
        }
}


void GDGlobals_trackSound(GDGlobals* this, int32_t index, PlayerComposite* player, int32_t volume) {
        J_S(HashMap_put(J_F(this->soundChannels), index, J_X(JAVA_WITH_OUTER(this, GDGlobals_Channel_new, player, volume))));
        J_VAR(double*, pending, J_X(HashMap_remove(J_F(this->pendingSoundPositions), JAVA_BOX(index))));
        if (pending != nullptr) {
            J_S(((typeof(&GDGlobals_positionSound)) java_virtual_method(this, "positionSound", "positionSound(int|double|double|double|)", (void*) &GDGlobals_positionSound))(this, index, J_F((*JAVA_AT(pending, 0))), J_F((*JAVA_AT(pending, 1))), J_F((*JAVA_AT(pending, 2)))));
        }
}


void GDGlobals_trackMusic(GDGlobals* this, int32_t index, PlayerComposite* player, int32_t volume) {
        J_S(HashMap_put(J_F(this->songVolumes), player, volume));
        J_S(HashMap_put(J_F(this->musicChannels), index, J_X(JAVA_WITH_OUTER(this, GDGlobals_Channel_new, player, volume))));
}


JAVA_REFS_OF(GDGlobals_Channel, nullptr, JAVA_FIELD_OFFSET(GDGlobals_Channel, player), JAVA_FIELD_OFFSET(GDGlobals_Channel, volume), JAVA_FIELD_OFFSET(GDGlobals_Channel, volumeFraction), JAVA_FIELD_OFFSET(GDGlobals_Channel, paused), JAVA_FIELD_OFFSET(GDGlobals_Channel, spatial), JAVA_FIELD_OFFSET(GDGlobals_Channel, x), JAVA_FIELD_OFFSET(GDGlobals_Channel, y), JAVA_FIELD_OFFSET(GDGlobals_Channel, z), JAVA_FIELD_OFFSET(GDGlobals_Channel, outer_this), -1);

    
    

static void GDGlobals_Channel_staticInitBody(void) {
}

void GDGlobals_Channel_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDGlobals$Channel", GDGlobals_Channel_staticInitBody);
}

void GDGlobals_Channel_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGlobals_Channel", nullptr);
    java_register_class_name("GDGlobals_Channel", "org.allbinary.game.canvas.GDGlobals$Channel");
    java_register_method("GDGlobals_Channel", "setVolume", (void*) GDGlobals_Channel_setVolume);
    java_register_method("GDGlobals_Channel", "setVolume(int|)", (void*) GDGlobals_Channel_setVolume);
    java_register_method("GDGlobals_Channel", "setVolume@2", (void*) GDGlobals_Channel_setVolume);
    registered = true;
}

static void GDGlobals_Channel_initFields(GDGlobals_Channel* this) {
        
        
        
        
        
        
        
        
}
    

    void GDGlobals_Channel_setVolume(GDGlobals_Channel* this, int32_t volume) {
            J_S(J_SET(this->volume, volume));
            if (J_X(!J_F(this->spatial))) {
                J_S(GDGlobals_setPlaybackVolume(((GDGlobals*) this->outer_this), J_F(this->player), volume));
                return;
            }
            double dx = J_X(J_X(J_F(this->x) - J_F(((GDGlobals*) this->outer_this)->listenerX)));
            double dy = J_X(J_X(J_F(this->y) - J_F(((GDGlobals*) this->outer_this)->listenerY)));
            double dz = J_X(J_X(J_F(this->z) - J_F(((GDGlobals*) this->outer_this)->listenerZ)));
            double distance = J_X(J_X(sqrt(dx * dx + dy * dy + dz * dz)));
            double horizontal = J_X(J_X(hypot(dx, dz)));
            double pan = (horizontal == 0.0 ? 0 : dx / horizontal);
            double level = J_X(J_X(JAVA_DIVIDE(J_X(J_X(volume * J_F(((GDGlobals*) this->outer_this)->masterVolume)) * J_F(((GDGlobals*) this->outer_this)->soundShare)), (J_X(10000 * J_X(JAVA_MAX(1, distance)))))));
            double angle = J_X(J_X(J_X((pan + 1.0) * J_X((Math_staticInit(), Math_PI))) / 4.0));
            J_S(({ void* c23_receiver = (void*) (J_F(this->player)); ((typeof(&PlayerComposite_setVolume)) java_virtual_method(c23_receiver, "setVolume", "setVolume(int|int|)", (void*) &PlayerComposite_setVolume))(c23_receiver, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(level * J_X(cos(angle))))))), J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(level * J_X(sin(angle)))))))); }));
    }
    

    void GDGlobals_Channel_init(GDGlobals_Channel* this, PlayerComposite* player, int32_t volume) {
    GDGlobals_Channel_register();
    GDGlobals_Channel_staticInit();
    J_PUT(this->outer_this, java_outer_take());
        GDGlobals_Channel_initFields(this);
            J_S(J_SET(this->player, player));
            J_S(J_SET(this->volume, volume));
    }

    GDGlobals_Channel* GDGlobals_Channel_new(PlayerComposite* player, int32_t volume) {
        GDGlobals_Channel* this = JAVA_NEW(GDGlobals_Channel);
        GDGlobals_Channel_init(this, player, volume);
        return this;
    }


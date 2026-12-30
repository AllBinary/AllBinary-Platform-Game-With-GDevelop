/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify

package allbinary

import (
    "errors"
    "fmt"
    "math"
    "math/rand"
    "os"
    "reflect"
    "runtime"
    "strconv"
    "strings"
    "time"
    "unicode"
)

var _ = errors.New
var _ = fmt.Sprint
var _ = math.Abs
var _ = rand.Float64
var _ = os.Exit
var _ = reflect.TypeOf
var _ = runtime.GC
var _ = strconv.Itoa
var _ = strings.Contains
var _ = time.Now
var _ = unicode.IsDigit

type GDGlobals struct {
    ExtensionNodes *HashMap
    ImplicitStructureStrings *HashMap
    SelectedLeaderboardIndex int
    HighScoresTitle string
    HighScoresNameArray []string
    HighScoresLongArray []int64
    MasterVolumeField float64
    ListenerX float64
    ListenerY float64
    ListenerZ float64
    PendingSoundPositions *HashMap
    SongShare int
    SoundShare int
    SongVolumes *HashMap
    SoundChannels *HashMap
    MusicChannels *HashMap
    LoadedSounds IHashSet
    ExtensionSounds *HashMap
    ExtraChannels *HashMap
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    GroupFactory *GroupFactory
    CommonStrings *CommonStrings
}


func (this *GDGlobals) initFields() {
    this.ExtensionNodes = NewHashMap()
    this.ImplicitStructureStrings = NewHashMap()
    
    this.HighScoresTitle = ""
    this.HighScoresNameArray = make([]string, 0)
    this.HighScoresLongArray = make([]int64, 0)
    this.MasterVolumeField = 100.0
    
    
    
    this.PendingSoundPositions = NewHashMap()
    this.SongShare = 100
    this.SoundShare = 100
    this.SongVolumes = NewHashMap()
    this.SoundChannels = NewHashMap()
    this.MusicChannels = NewHashMap()
    this.LoadedSounds = NewHashSet()
    this.ExtensionSounds = NewHashMap()
    this.ExtraChannels = NewHashMap()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.GroupFactory = GroupFactory_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
}

func NewGDGlobals() *GDGlobals {
    this := &GDGlobals{}
    this.initFields()
    return this
}


func (this *GDGlobals) RegisterExtensionNode(name string, node *GDNode) {
        if node != nil {
            this.ExtensionNodes.Put(name, node)
        }
}


// throws Exception
func (this *GDGlobals) ExtensionNode(name string, registry any) *GDNode {
        if this.ExtensionNodes.ContainsKey(name) {
            return this.ExtensionNodes.Get(name)
        }
        return func() *GDNode { value := any(Java_ClassGetField(reflect.TypeOf(registry), name).Get(registry)); if value == nil { var zero *GDNode; return zero }; return value.(*GDNode) }()
}


func (this *GDGlobals) PositionSound(index int, x float64, y float64, z float64) {
        var sound *Channel = this.SoundChannels.Get(index); _ = sound
        if sound == nil {
            this.PendingSoundPositions.Put(index, []float64{x, y, z})
            return
        }
        sound.Spatial = true
        sound.X = x
        sound.Y = y
        sound.Z = z
        sound.SetVolume(sound.Volume)
}


func (this *GDGlobals) MoveListener(x float64, y float64, z float64) {
        if this.ListenerX == x && this.ListenerY == y && this.ListenerZ == z {
            return
        }
        this.ListenerX = x
        this.ListenerY = y
        this.ListenerZ = z
        /* Otherwise - statement - ForEachStmt */
}


func (this *GDGlobals) MasterVolume() float64 {
        return this.MasterVolumeField
}


func (this *GDGlobals) SetPlaybackVolume(player *PlayerComposite, requested int) {
        var share int = func() int { if this.SongVolumes.ContainsKey(player) { return this.SongShare }; return this.SoundShare }(); _ = share
        var level int = int(int64(math.Floor(float64(float64(requested) * this.MasterVolumeField / 100.0 * float64(share) / 100.0) + 0.5))); _ = level
        player.SetVolume(level, level)
}


func (this *GDGlobals) SetSongVolume(player *PlayerComposite, requested int) {
        this.SongVolumes.Put(player, requested)
        this.SetPlaybackVolume(player, requested)
}


func (this *GDGlobals) SongLevel(requested int) int {
        return requested * this.SongShare / 100
}


func (this *GDGlobals) SetVolumeShares(songShare int, soundShare int) {
        if this.SongShare == songShare && this.SoundShare == soundShare {
            return
        }
        this.SongShare = songShare
        this.SoundShare = soundShare
        /* Otherwise - statement - ForEachStmt */
        /* Otherwise - statement - ForEachStmt */
        /* Otherwise - statement - ForEachStmt */
}


func (this *GDGlobals) SetMasterVolume(value float64) {
        this.MasterVolumeField = float64(max(0, min(100.0, value)))
        /* Otherwise - statement - ForEachStmt */
        /* Otherwise - statement - ForEachStmt */
}


// throws Exception
func (this *GDGlobals) PlayExtensionSound_1(name string) {
        this.PlayExtensionSound(name, 100)
}

// Java overloads of GDGlobals.playExtensionSound
func (this *GDGlobals) PlayExtensionSound(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 1 && Java_IsArg[string](args[0], pass) {
            this.PlayExtensionSound_1(Java_Arg[string](args[0]))
            return
        }
        if len(args) == 2 && Java_IsArg[string](args[0], pass) && Java_IsArg[int](args[1], pass) {
            this.PlayExtensionSound_2(Java_Arg[string](args[0]), Java_Arg[int](args[1]))
            return
        }
    }
    panic("No Java overload of GDGlobals.playExtensionSound for the arguments")
}


// throws Exception
func (this *GDGlobals) PlayExtensionSound_2(name string, volume int) {
        if !strings.HasSuffix(name, ".wav") || strings.Contains(name, "/") || strings.Contains(name, "\\") || strings.Contains(name, "..") {
            panic(errors.New(fmt.Sprint("Expected a packaged WAV resource")))
        }
        if !this.ExtensionSounds.ContainsKey(name) {
            this.ExtensionSounds.Put(name, NewGDExtensionSound(name))
        }
        var player *PlayerComposite = this.PrepareAudio(this.ExtensionSounds.Get(name)); _ = player
        this.SetPlaybackVolume(player, volume)
        player.Start()
}


// throws Exception
func (this *GDGlobals) PrepareAudio(sound ISound) *PlayerComposite {
        this.LoadedSounds.Add(sound)
        if sound.GetPlayerP() == NoPlayer_NO_PLAYER {
            sound.Init()
        }
        return func() *PlayerComposite { value := any(sound.GetPlayerP()); if value == nil { var zero *PlayerComposite; return zero }; return value.(*PlayerComposite) }()
}


// throws Exception
func (this *GDGlobals) IncludeLoadedAudio(sounds IBasicArrayList) {
        for i := int(0); i < sounds.Size(); i++ {
            this.LoadedSounds.Add(func() ISound { value := any(sounds.Get(i)); if value == nil { var zero ISound; return zero }; return value.(ISound) }())
        }
}


// throws Exception
func (this *GDGlobals) UnloadAllAudio(channels []IBasicArrayList) {
        /* Otherwise - statement - ForEachStmt */
        this.MusicChannels.Clear()
        this.PendingSoundPositions.Clear()
        this.SoundChannels.Clear()
        this.ExtraChannels.Clear()
        /* Otherwise - statement - ForEachStmt */
}


// throws Exception
func (this *GDGlobals) UnloadAudio(sound ISound) {
        this.LoadedSounds.Remove(sound)
        if sound.GetPlayerP() == NoPlayer_NO_PLAYER {
            return
        }
        var player Player = sound.GetPlayerP(); _ = player
        this.SoundChannels.Values().RemoveIf(NewGDGlobals_Anonymous1(this, player, NewPredicate[*Channel]()))
        this.MusicChannels.Values().RemoveIf(NewGDGlobals_Anonymous2(this, player, NewPredicate[*Channel]()))
        this.SongVolumes.Remove(player)
        player.Stop()
        player.Deallocate()
        player.Close()
        sound.SetPlayerP(NoPlayer_NO_PLAYER)
}


func (this *GDGlobals) MusicPaused(index int) bool {
        var music *Channel = this.MusicChannels.Get(index); _ = music
        return music != nil && music.Paused
}


func (this *GDGlobals) MusicPlaying(index int) bool {
        var music *Channel = this.MusicChannels.Get(index); _ = music
        return music != nil && !music.Paused && music.Player.GetState() == Player_STARTED
}


func (this *GDGlobals) SoundPaused(index int) bool {
        var channel *Channel = this.SoundChannels.Get(index); _ = channel
        return channel != nil && channel.Paused
}


func (this *GDGlobals) SoundStopped(index int) bool {
        var channel *Channel = this.SoundChannels.Get(index); _ = channel
        if channel == nil {
            return true
        }
        if channel.Paused {
            return false
        }
        var state int = channel.Player.GetState(); _ = state
        return state == Player_PREFETCHED || state == Player_CLOSED
}


func (this *GDGlobals) ChannelIndex(expression *GDNode, argument string) int {
        var objects []any = []any{"", argument}; _ = objects
        expression.ProcessExtensionParams(objects, make([]int, 2), make([]int64, 2), make([]float32, 2))
        return Java_NumberIntValue((func() any { value := any(expression.GetReturnValue()); if value == nil { var zero any; return zero }; return value.(any) }()))
}


func (this *GDGlobals) ChannelList(channels []IBasicArrayList, index int) IBasicArrayList {
        if index >= 0 && index < len(channels) {
            return channels[index]
        }
        if index < 0 {
            panic(errors.New(fmt.Sprint("Negative channel " + fmt.Sprint(index))))
        }
        if !this.ExtraChannels.ContainsKey(index) {
            this.ExtraChannels.Put(index, NewBasicArrayListD())
        }
        return this.ExtraChannels.Get(index)
}


// throws Exception
func (this *GDGlobals) StopSoundChannel(index int) {
        var channel *Channel = this.SoundChannels.Remove(index); _ = channel
        if channel != nil {
            channel.Player.Stop()
        }
}


// throws Exception
func (this *GDGlobals) StopMusicChannel(index int) {
        var channel *Channel = this.MusicChannels.Remove(index); _ = channel
        if channel != nil {
            channel.Player.Stop()
        }
}


func GDGlobals_Pitch(channel *Channel) float64 {
        if channel == nil {
            return 1.0
        }
        var control Control = channel.Player.GetControl("RateControl"); _ = control
        if func() bool { _, ok := any(control).(RateControl); return ok }() {
            return float64((func() RateControl { value := any(control); if value == nil { var zero RateControl; return zero }; return value.(RateControl) }()).GetRate()) / 100000.0
        }
        return 1.0
}


func GDGlobals_ApplyPitch(player *PlayerComposite, pitch float64) {
        var control Control = player.GetControl("RateControl"); _ = control
        if func() bool { _, ok := any(control).(RateControl); return ok }() {
            (func() RateControl { value := any(control); if value == nil { var zero RateControl; return zero }; return value.(RateControl) }()).SetRate(int(int64(math.Floor(float64(max(0.5, float64(min(4.0, pitch))) * 100000) + 0.5))))
        }
}


func (this *GDGlobals) TrackSound(index int, player *PlayerComposite, volume int) {
        this.SoundChannels.Put(index, NewChannel(this, player, volume))
        var pending []float64 = this.PendingSoundPositions.Remove(index); _ = pending
        if pending != nil {
            this.PositionSound(index, pending[0], pending[1], pending[2])
        }
}


func (this *GDGlobals) TrackMusic(index int, player *PlayerComposite, volume int) {
        this.SongVolumes.Put(player, volume)
        this.MusicChannels.Put(index, NewChannel(this, player, volume))
}

// Java anonymous class body: new Predicate() { ... }
type GDGlobals_Anonymous1 struct {
    Predicate
    Outer *GDGlobals
    jcapture_player Player
}

func NewGDGlobals_Anonymous1(outer *GDGlobals, jcapture_player Player, base *Predicate) *GDGlobals_Anonymous1 {
    this := &GDGlobals_Anonymous1{}
    this.Predicate = *base
    this.Outer = outer
    this.jcapture_player = jcapture_player
    return this
}

        func (jself *GDGlobals_Anonymous1) Test(channel *Channel) bool {
            this := jself.Outer
            _ = this
            player := jself.jcapture_player
            _ = player
                return channel.Player == player
        }

// Java anonymous class body: new Predicate() { ... }
type GDGlobals_Anonymous2 struct {
    Predicate
    Outer *GDGlobals
    jcapture_player Player
}

func NewGDGlobals_Anonymous2(outer *GDGlobals, jcapture_player Player, base *Predicate) *GDGlobals_Anonymous2 {
    this := &GDGlobals_Anonymous2{}
    this.Predicate = *base
    this.Outer = outer
    this.jcapture_player = jcapture_player
    return this
}

        func (jself *GDGlobals_Anonymous2) Test(channel *Channel) bool {
            this := jself.Outer
            _ = this
            player := jself.jcapture_player
            _ = player
                return channel.Player == player
        }

// Sound and music channels have separate identifiers and persist across scenes.
type Channel struct {
    Outer *GDGlobals
    Player *PlayerComposite
    Volume int
    VolumeFraction float64
    Paused bool
    Spatial bool
    X float64
    Y float64
    Z float64
}


func (this *Channel) initFields() {
        
        
        
        
        
        
        
        
}
    

    func (this *Channel) SetVolume(volume int) {
            this.Volume = volume
            if !this.Spatial {
                this.Outer.SetPlaybackVolume(this.Player, volume)
                return
            }
            var dx float64 = this.X - float64(this.Outer.ListenerX); _ = dx
            var dy float64 = this.Y - float64(this.Outer.ListenerY); _ = dy
            var dz float64 = this.Z - float64(this.Outer.ListenerZ); _ = dz
            var distance float64 = math.Sqrt(float64(dx * dx + dy * dy + dz * dz)); _ = distance
            var horizontal float64 = math.Hypot(float64(dx), float64(dz)); _ = horizontal
            var pan float64 = func() float64 { if horizontal == 0.0 { return 0.0 }; return dx / horizontal }(); _ = pan
            var level float64 = volume * this.Outer.MasterVolumeField * this.Outer.SoundShare / (10000 * max(1.0, distance)); _ = level
            var angle float64 = (pan + 1.0) * Math_PI / 4.0; _ = angle
            this.Player.SetVolume(int(int64(math.Floor(float64(level * math.Cos(float64(angle))) + 0.5))), int(int64(math.Floor(float64(level * math.Sin(float64(angle))) + 0.5))))
    }
    

    func NewChannel(outer *GDGlobals, player *PlayerComposite, volume int) *Channel {
        this := &Channel{}
        this.Outer = outer
        this.initFields()
            this.Player = player
            this.Volume = volume
        return this
    }


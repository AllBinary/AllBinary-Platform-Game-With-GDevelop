namespace rec AllBinary

// Generated Code Do Not Modify
(*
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
 *)

[<AllowNullLiteral>]
type GDGlobals =
    [<DefaultValue(false)>] val mutable extensionNodes : HashMap
    [<DefaultValue(false)>] val mutable implicitStructureStrings : HashMap
    [<DefaultValue(false)>] val mutable selectedLeaderboardIndex : int
    [<DefaultValue(false)>] val mutable highScoresTitle : string
    [<DefaultValue(false)>] val mutable highScoresNameArray : string[]
    [<DefaultValue(false)>] val mutable highScoresLongArray : int64[]
    [<DefaultValue(false)>] val mutable masterVolume_jfield : float
    [<DefaultValue(false)>] val mutable listenerX : float
    [<DefaultValue(false)>] val mutable listenerY : float
    [<DefaultValue(false)>] val mutable listenerZ : float
    [<DefaultValue(false)>] val mutable pendingSoundPositions : HashMap
    [<DefaultValue(false)>] val mutable songShare : int
    [<DefaultValue(false)>] val mutable soundShare : int
    [<DefaultValue(false)>] val mutable songVolumes : HashMap
    [<DefaultValue(false)>] val mutable soundChannels : HashMap
    [<DefaultValue(false)>] val mutable musicChannels : HashMap
    [<DefaultValue(false)>] val mutable loadedSounds : HashSet
    [<DefaultValue(false)>] val mutable extensionSounds : HashMap
    [<DefaultValue(false)>] val mutable extraChannels : HashMap
    [<DefaultValue(false)>] val mutable nullUtil : NullUtil
    [<DefaultValue(false)>] val mutable arrayUtil : ArrayUtil
    [<DefaultValue(false)>] val mutable groupFactory : GroupFactory
    [<DefaultValue(false)>] val mutable commonStrings : CommonStrings
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGlobals.jclinitDone then
            GDGlobals.jclinitDone <- true
            GDGlobals.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDGlobals()
    member this.jfields_GDGlobals() : unit =
        this.extensionNodes <- (new HashMap())
        this.implicitStructureStrings <- (new HashMap())
        this.highScoresTitle <- ""
        this.highScoresNameArray <- (Array.zeroCreate<string> (0))
        this.highScoresLongArray <- (Array.zeroCreate<int64> (0))
        this.masterVolume_jfield <- 100.0
        this.pendingSoundPositions <- (new HashMap())
        this.songShare <- 100
        this.soundShare <- 100
        this.songVolumes <- (new HashMap())
        this.soundChannels <- (new HashMap())
        this.musicChannels <- (new HashMap())
        this.loadedSounds <- (new HashSet())
        this.extensionSounds <- (new HashMap())
        this.extraChannels <- (new HashMap())
        this.nullUtil <- NullUtil.getInstance()
        this.arrayUtil <- ArrayUtil.getInstance()
        this.groupFactory <- GroupFactory.getInstance()
        this.commonStrings <- CommonStrings.getInstance()
        ()
    
    abstract registerExtensionNode : name: string * node: GDNode -> unit
    default this.registerExtensionNode(name: string, node: GDNode) : unit =
        if not (JR.same(node, null)) then
            ignore (this.extensionNodes.put(name, node))
    
    abstract extensionNode : name: string * registry: obj -> GDNode
    default this.extensionNode(name: string, registry: obj) : GDNode =
        let mutable jflow = 0
        let mutable jret : GDNode = Unchecked.defaultof<GDNode>
        if this.extensionNodes.containsKey(name) then
            jret <- (box (this.extensionNodes.get(name)) :?> GDNode)
            jflow <- 1
        if jflow = 0 then
            jret <- (box (JClass.getField(JR.getClass(registry), name).get(registry)) :?> GDNode)
            jflow <- 1
        jret
    
    abstract positionSound : index: int * x: float * y: float * z: float -> unit
    default this.positionSound(index: int, x: float, y: float, z: float) : unit =
        let mutable jflow = 0
        let mutable sound : GDGlobals_Channel = (box (this.soundChannels.get(Integer.valueOf(index))) :?> GDGlobals_Channel)
        if (JR.same(sound, null)) then
            ignore (this.pendingSoundPositions.put(Integer.valueOf(index), ([| x; y; z |] : float[])))
            jflow <- 1
        if jflow = 0 then
            sound.spatial <- true
            sound.x <- x
            sound.y <- y
            sound.z <- z
            sound.setVolume(sound.volume)
        ()
    
    abstract moveListener : x: float * y: float * z: float -> unit
    default this.moveListener(x: float, y: float, z: float) : unit =
        let mutable jflow = 0
        if ((this.listenerX = x) && (this.listenerY = y)) && (this.listenerZ = z) then
            jflow <- 1
        if jflow = 0 then
            this.listenerX <- x
            this.listenerY <- y
            this.listenerZ <- z
            let jarr1 = JR.toArray(this.soundChannels.values())
            let mutable ji1 = 0
            while ji1 < jarr1.Length do
                let mutable sound : GDGlobals_Channel = (box (jarr1.[ji1]) :?> GDGlobals_Channel)
                ji1 <- ji1 + 1
                if sound.spatial then
                    sound.setVolume(sound.volume)
    
    abstract masterVolume : unit -> float
    default this.masterVolume() : float =
        this.masterVolume_jfield
    
    abstract setPlaybackVolume : player: PlayerComposite * requested: int -> unit
    default this.setPlaybackVolume(player: PlayerComposite, requested: int) : unit =
        let mutable share : int = (if this.songVolumes.containsKey(player) then this.songShare else this.soundShare)
        let mutable level : int = int (JMath.round((((((float (requested)) * this.masterVolume_jfield) / (100.0)) * (float (share))) / (100.0))))
        player.setVolume(level, level)
        ()
    
    abstract setSongVolume : player: PlayerComposite * requested: int -> unit
    default this.setSongVolume(player: PlayerComposite, requested: int) : unit =
        ignore (this.songVolumes.put(player, Integer.valueOf(requested)))
        this.setPlaybackVolume(player, requested)
        ()
    
    abstract songLevel : requested: int -> int
    default this.songLevel(requested: int) : int =
        (requested * this.songShare) / 100
    
    abstract setVolumeShares : songShare: int * soundShare: int -> unit
    default this.setVolumeShares(songShare: int, soundShare: int) : unit =
        let mutable jflow = 0
        if (this.songShare = songShare) && (this.soundShare = soundShare) then
            jflow <- 1
        if jflow = 0 then
            this.songShare <- songShare
            this.soundShare <- soundShare
            let jarr2 = JR.toArray(this.songVolumes.keySet())
            let mutable ji2 = 0
            while ji2 < jarr2.Length do
                let mutable player : PlayerComposite = (box (jarr2.[ji2]) :?> PlayerComposite)
                ji2 <- ji2 + 1
                this.setPlaybackVolume(player, ((box (this.songVolumes.get(player)) :?> Integer)).intValue())
            let jarr3 = JR.toArray(this.soundChannels.values())
            let mutable ji3 = 0
            while ji3 < jarr3.Length do
                let mutable channel : GDGlobals_Channel = (box (jarr3.[ji3]) :?> GDGlobals_Channel)
                ji3 <- ji3 + 1
                channel.setVolume(channel.volume)
            let jarr4 = JR.toArray(this.musicChannels.values())
            let mutable ji4 = 0
            while ji4 < jarr4.Length do
                let mutable channel : GDGlobals_Channel = (box (jarr4.[ji4]) :?> GDGlobals_Channel)
                ji4 <- ji4 + 1
                channel.setVolume(channel.volume)
    
    abstract setMasterVolume : value: float -> unit
    default this.setMasterVolume(value: float) : unit =
        this.masterVolume_jfield <- JMath.max(0.0, JMath.min(100.0, value))
        let jarr5 = JR.toArray(this.soundChannels.values())
        let mutable ji5 = 0
        while ji5 < jarr5.Length do
            let mutable channel : GDGlobals_Channel = (box (jarr5.[ji5]) :?> GDGlobals_Channel)
            ji5 <- ji5 + 1
            channel.setVolume(channel.volume)
        let jarr6 = JR.toArray(this.musicChannels.values())
        let mutable ji6 = 0
        while ji6 < jarr6.Length do
            let mutable channel : GDGlobals_Channel = (box (jarr6.[ji6]) :?> GDGlobals_Channel)
            ji6 <- ji6 + 1
            channel.setVolume(channel.volume)
    
    abstract playExtensionSound : name: string -> unit
    default this.playExtensionSound(name: string) : unit =
        this.playExtensionSound(name, 100)
        ()
    
    abstract playExtensionSound : name: string * volume: int -> unit
    default this.playExtensionSound(name: string, volume: int) : unit =
        if (((not (JString.endsWith(name, ".wav"))) || JString.contains(name, "/")) || JString.contains(name, "\\")) || JString.contains(name, "..") then
            raise ((new JIllegalArgumentException("Expected a packaged WAV resource")))
        if not (this.extensionSounds.containsKey(name)) then
            ignore (this.extensionSounds.put(name, (new GDExtensionSound(name))))
        let mutable player : PlayerComposite = this.prepareAudio((box (this.extensionSounds.get(name)) :?> Sound))
        this.setPlaybackVolume(player, volume)
        player.start()
        ()
    
    abstract prepareAudio : sound: Sound -> PlayerComposite
    default this.prepareAudio(sound: Sound) : PlayerComposite =
        ignore (this.loadedSounds.add(sound))
        if (JR.same(sound.getPlayerP(), NoPlayer.NO_PLAYER)) then
            sound.init()
        (box (sound.getPlayerP()) :?> PlayerComposite)
    
    member this.includeLoadedAudio(sounds: BasicArrayList) : unit =
        let mutable i : int = 0
        while i < sounds.size() do
            ignore (this.loadedSounds.add((box (sounds.get(i)) :?> Sound)))
            i <- i + 1
    
    abstract unloadAllAudio : channels: BasicArrayList[] -> unit
    default this.unloadAllAudio(channels: BasicArrayList[]) : unit =
        let jarr8 = JR.toArray((new HashSet(this.loadedSounds)))
        let mutable ji8 = 0
        while ji8 < jarr8.Length do
            let mutable sound : Sound = (box (jarr8.[ji8]) :?> Sound)
            ji8 <- ji8 + 1
            this.unloadAudio(sound)
        ignore (this.musicChannels.clear())
        ignore (this.pendingSoundPositions.clear())
        ignore (this.soundChannels.clear())
        ignore (this.extraChannels.clear())
        let jarr9 = channels
        let mutable ji9 = 0
        while ji9 < jarr9.Length do
            let mutable list_ : BasicArrayList = jarr9.[ji9]
            ji9 <- ji9 + 1
            if not (JR.same(list_, null)) then
                list_.clear()
    
    static member removeChannels(channels: HashMap, player: Player) : unit =
        let mutable matching : HashSet = (new HashSet())
        let jarr10 = JR.toArray(channels.keySet())
        let mutable ji10 = 0
        while ji10 < jarr10.Length do
            let mutable index : Integer = (box (jarr10.[ji10]) :?> Integer)
            ji10 <- ji10 + 1
            if (JR.same(((box (channels.get(index)) :?> GDGlobals_Channel)).player, player)) then
                ignore (matching.add(index))
        let jarr11 = JR.toArray(matching)
        let mutable ji11 = 0
        while ji11 < jarr11.Length do
            let mutable index : Integer = (box (jarr11.[ji11]) :?> Integer)
            ji11 <- ji11 + 1
            ignore (channels.remove(index))
    
    abstract unloadAudio : sound: Sound -> unit
    default this.unloadAudio(sound: Sound) : unit =
        let mutable jflow = 0
        ignore (this.loadedSounds.remove(sound))
        if (JR.same(sound.getPlayerP(), NoPlayer.NO_PLAYER)) then
            jflow <- 1
        if jflow = 0 then
            let mutable player : Player = sound.getPlayerP()
            GDGlobals.removeChannels(this.soundChannels, player)
            GDGlobals.removeChannels(this.musicChannels, player)
            ignore (this.songVolumes.remove(player))
            player.stop()
            player.deallocate()
            player.close()
            sound.setPlayerP(NoPlayer.NO_PLAYER)
        ()
    
    abstract musicPaused : index: int -> bool
    default this.musicPaused(index: int) : bool =
        let mutable music : GDGlobals_Channel = (box (this.musicChannels.get(Integer.valueOf(index))) :?> GDGlobals_Channel)
        (not (JR.same(music, null))) && music.paused
    
    abstract musicPlaying : index: int -> bool
    default this.musicPlaying(index: int) : bool =
        let mutable music : GDGlobals_Channel = (box (this.musicChannels.get(Integer.valueOf(index))) :?> GDGlobals_Channel)
        ((not (JR.same(music, null))) && (not (music.paused))) && (music.player.getState() = Player.STARTED)
    
    abstract soundPaused : index: int -> bool
    default this.soundPaused(index: int) : bool =
        let mutable channel : GDGlobals_Channel = (box (this.soundChannels.get(Integer.valueOf(index))) :?> GDGlobals_Channel)
        (not (JR.same(channel, null))) && channel.paused
    
    abstract soundStopped : index: int -> bool
    default this.soundStopped(index: int) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable channel : GDGlobals_Channel = (box (this.soundChannels.get(Integer.valueOf(index))) :?> GDGlobals_Channel)
        if (JR.same(channel, null)) then
            jret <- true
            jflow <- 1
        if jflow = 0 then
            if channel.paused then
                jret <- false
                jflow <- 1
            if jflow = 0 then
                let mutable state : int = channel.player.getState()
                jret <- (state = Player.PREFETCHED) || (state = Player.CLOSED)
                jflow <- 1
        jret
    
    abstract channelIndex : expression: GDNode * argument: string -> int
    default this.channelIndex(expression: GDNode, argument: string) : int =
        let mutable objects : obj[] = ([| ""; argument |] : obj[])
        ignore (expression.processExtensionParams(objects, (Array.zeroCreate<int> (2)), (Array.zeroCreate<int64> (2)), (Array.zeroCreate<float32> (2))))
        ((box (expression.getReturnValue()) :?> Number)).intValue()
    
    abstract channelList : channels: BasicArrayList[] * index: int -> BasicArrayList
    default this.channelList(channels: BasicArrayList[], index: int) : BasicArrayList =
        let mutable jflow = 0
        let mutable jret : BasicArrayList = Unchecked.defaultof<BasicArrayList>
        if (index >= 0) && (index < channels.Length) then
            jret <- channels.[index]
            jflow <- 1
        if jflow = 0 then
            if index < 0 then
                raise ((new JIllegalArgumentException((JR.nn("Negative channel ") + JR.str(index)))))
            if not (this.extraChannels.containsKey(Integer.valueOf(index))) then
                ignore (this.extraChannels.put(Integer.valueOf(index), (new BasicArrayListD())))
            jret <- (box (this.extraChannels.get(Integer.valueOf(index))) :?> BasicArrayList)
            jflow <- 1
        jret
    
    abstract stopSoundChannel : index: int -> unit
    default this.stopSoundChannel(index: int) : unit =
        let mutable channel : GDGlobals_Channel = (box (this.soundChannels.remove(Integer.valueOf(index))) :?> GDGlobals_Channel)
        if not (JR.same(channel, null)) then
            channel.player.stop()
    
    abstract stopMusicChannel : index: int -> unit
    default this.stopMusicChannel(index: int) : unit =
        let mutable channel : GDGlobals_Channel = (box (this.musicChannels.remove(Integer.valueOf(index))) :?> GDGlobals_Channel)
        if not (JR.same(channel, null)) then
            channel.player.stop()
    
    static member pitch(channel: GDGlobals_Channel) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if (JR.same(channel, null)) then
            jret <- 1.0
            jflow <- 1
        if jflow = 0 then
            let mutable control : Control = channel.player.getControl("RateControl")
            if (box (control) :? RateControl) then
                jret <- (float (((box (control) :?> RateControl)).getRate())) / 100000.0
                jflow <- 1
            if jflow = 0 then
                jret <- 1.0
                jflow <- 1
        jret
    
    static member applyPitch(player: PlayerComposite, pitch: float) : unit =
        let mutable control : Control = player.getControl("RateControl")
        if (box (control) :? RateControl) then
            ignore (((box (control) :?> RateControl)).setRate(int (JMath.round((JMath.max(0.5, JMath.min(4.0, pitch)) * (100000.0))))))
    
    abstract trackSound : index: int * player: PlayerComposite * volume: int -> unit
    default this.trackSound(index: int, player: PlayerComposite, volume: int) : unit =
        ignore (this.soundChannels.put(Integer.valueOf(index), (new GDGlobals_Channel(this, player, volume))))
        let mutable pending : float[] = (box (this.pendingSoundPositions.remove(Integer.valueOf(index))) :?> float[])
        if not (JR.same(pending, null)) then
            this.positionSound(index, pending.[0], pending.[1], pending.[2])
    
    abstract trackMusic : index: int * player: PlayerComposite * volume: int -> unit
    default this.trackMusic(index: int, player: PlayerComposite, volume: int) : unit =
        ignore (this.songVolumes.put(player, Integer.valueOf(volume)))
        ignore (this.musicChannels.put(Integer.valueOf(index), (new GDGlobals_Channel(this, player, volume))))
        ()


[<AllowNullLiteral>]
type GDGlobals_Channel =
    [<DefaultValue(false)>] val mutable player : PlayerComposite
    [<DefaultValue(false)>] val mutable volume : int
    [<DefaultValue(false)>] val mutable volumeFraction : float
    [<DefaultValue(false)>] val mutable paused : bool
    [<DefaultValue(false)>] val mutable spatial : bool
    [<DefaultValue(false)>] val mutable x : float
    [<DefaultValue(false)>] val mutable y : float
    [<DefaultValue(false)>] val mutable z : float
    [<DefaultValue(false)>] val mutable jouter : GDGlobals
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGlobals_Channel.jclinitDone then
            GDGlobals_Channel.jclinitDone <- true
            GDGlobals_Channel.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    member this.setVolume(volume: int) : unit =
        let mutable jflow = 0
        this.volume <- volume
        if not (this.spatial) then
            this.jouter.setPlaybackVolume(this.player, volume)
            jflow <- 1
        if jflow = 0 then
            let mutable dx : float = this.x - this.jouter.listenerX
            let mutable dy : float = this.y - this.jouter.listenerY
            let mutable dz : float = this.z - this.jouter.listenerZ
            let mutable distance : float = JMath.sqrt((((dx * dx) + (dy * dy)) + (dz * dz)))
            let mutable horizontal : float = JMath.hypot(dx, dz)
            let mutable pan : float = (if horizontal = (0.0) then 0.0 else dx / horizontal)
            let mutable level : float = (((float (volume)) * this.jouter.masterVolume_jfield) * (float (this.jouter.soundShare))) / ((10000.0) * JMath.max(1.0, distance))
            let mutable angle : float = ((pan + (1.0)) * JMath.PI) / (4.0)
            this.player.setVolume(int (JMath.round((level * JMath.cos(angle)))), int (JMath.round((level * JMath.sin(angle)))))
        ()
    
    new (jouter: GDGlobals, player: PlayerComposite, volume: int) as this =
        {  }
        then
            this.jouter <- jouter
            this.jctor1(player, volume)
    member this.jctor1(player: PlayerComposite, volume: int) : unit =
        this.player <- player
        this.volume <- volume
        ()



# Generated Code Do Not Modify
# package org.allbinary.media.audio.music

# extends BaseMusicService: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct MusicService <: JObject
    MusicService() = new()
end


function initFieldsMusicService(this::MusicService)
    nothing
end

function initMusicService(this::MusicService)
    jInitBase(:BaseMusicService, this)
    initFieldsMusicService(this)
end

function newMusicService()
    this = MusicService()
    initMusicService(this)
    this
end


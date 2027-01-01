# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# The host decides whether and how to provide speech recognition. 
mutable struct GDVoiceRecognition <: JObject
    status_pGDVoiceRecognition::Any
    error_pGDVoiceRecognition::Any
    result_pGDVoiceRecognition::Any
    success_pGDVoiceRecognition::Bool
    failed_pGDVoiceRecognition::Bool
    GDVoiceRecognition() = new(nothing, nothing, nothing, false, false)
end


function initFieldsGDVoiceRecognition(this::GDVoiceRecognition)
    this.status_pGDVoiceRecognition = ""
    this.error_pGDVoiceRecognition = ""
    this.result_pGDVoiceRecognition = ""
    
    
    nothing
end

function initGDVoiceRecognition(this::GDVoiceRecognition)
    initFieldsGDVoiceRecognition(this)
end

function newGDVoiceRecognition()
    this = GDVoiceRecognition()
    initGDVoiceRecognition(this)
    this
end


function listen(this::GDVoiceRecognition, language)
        AllBinary.reject(this, "Speech recognition unavailable")
        nothing
end


function begin_(this::GDVoiceRecognition, message)
        this.success_pGDVoiceRecognition = false
        this.failed_pGDVoiceRecognition = false
        this.error_pGDVoiceRecognition = ""
        this.result_pGDVoiceRecognition = ""
        this.status_pGDVoiceRecognition = message
        nothing
end


function reject(this::GDVoiceRecognition, message)
        AllBinary.begin_(this, message)
        this.error_pGDVoiceRecognition = message
        this.failed_pGDVoiceRecognition = true
        nothing
end


function recognized(this::GDVoiceRecognition, text)
        AllBinary.begin_(this, "Recognized")
        this.result_pGDVoiceRecognition = text
        this.success_pGDVoiceRecognition = true
        nothing
end


function success(this::GDVoiceRecognition)
        return this.success_pGDVoiceRecognition
end


function failed(this::GDVoiceRecognition)
        return this.failed_pGDVoiceRecognition
end


function status(this::GDVoiceRecognition)
        return this.status_pGDVoiceRecognition
end


function error(this::GDVoiceRecognition)
        return this.error_pGDVoiceRecognition
end


function result(this::GDVoiceRecognition)
        return this.result_pGDVoiceRecognition
end


#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.game.init
# java-import org.allbinary.game.resource.ResourceInitialization
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
# java-import javax.microedition.lcdui.CommandListener
# java-import org.allbinary.game.configuration.GDGameGameFeatures
# java-import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

# extends GDGameStaticInitializer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct J2MEGDGameStaticInitializer <: JObject
    platformGameInitialized_pJ2MEGDGameStaticInitializer::Bool
    J2MEGDGameStaticInitializer() = new(false)
end


function initFieldsJ2MEGDGameStaticInitializer(this::J2MEGDGameStaticInitializer)
    
    nothing
end


function initJ2MEGDGameStaticInitializer(this::J2MEGDGameStaticInitializer, resourceInitializationArray, portion)
        jInitBase(:GDGameStaticInitializer, this, resourceInitializationArray, portion)
        initFieldsJ2MEGDGameStaticInitializer(this)
        nothing
end

function newJ2MEGDGameStaticInitializer(resourceInitializationArray, portion)
    initializeJavaClass(J2MEGDGameStaticInitializer)
    this = J2MEGDGameStaticInitializer()
    initJ2MEGDGameStaticInitializer(this, resourceInitializationArray, portion)
    this
end


function initKey(this::J2MEGDGameStaticInitializer, portion)
        jSuperInvoke(AllBinary.initKey, GDGameStaticInitializer, this, portion)
        nothing
end


function init(this::J2MEGDGameStaticInitializer, abeClientInformation::jOverloadType(:AbeClientInformationInterface), commandListener::jOverloadType(:CommandListener), level)
        jSuperInvoke(AllBinary.init, GDGameStaticInitializer, this, abeClientInformation, commandListener, level)
        if AllBinary.isPlatformGameInitialized(this)
            return
        end
        AllBinary.setPlatformGameInitialized(this, true)
        AllBinary.addNormalPortion(AllBinary.getInstance(ProgressCanvasFactory), (50 % Int32), "Game Options")
        AllBinary.init(AllBinary.newGDGameGameFeatures())
        nothing
end


function setPlatformGameInitialized(this::J2MEGDGameStaticInitializer, platformGameInitialized)
        this.platformGameInitialized_pJ2MEGDGameStaticInitializer = platformGameInitialized
        nothing
end


function isPlatformGameInitialized(this::J2MEGDGameStaticInitializer)
        return this.platformGameInitialized_pJ2MEGDGameStaticInitializer
end


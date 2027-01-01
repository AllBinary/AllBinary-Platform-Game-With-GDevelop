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
package org.allbinary.game.canvas;

import jre.util.HashMap;
import jre.util.HashSet;
import javax.microedition.media.Control;
import javax.microedition.media.control.RateControl;
import org.allbinary.game.layout.GDNode;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import javax.microedition.media.Player;
import org.allbinary.media.audio.CompositeSound;
import org.allbinary.media.audio.NoPlayer;
import org.allbinary.media.audio.Sound;
import org.allbinary.media.audio.PlayerComposite;
import org.allbinary.game.identification.GroupFactory;
import org.allbinary.logic.NullUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.util.ArrayUtil;

// Sound and music channels have separate identifiers and persist across scenes.
@:allow(org.allbinary.game.canvas) class GDGlobals_Channel {
    public var jouter : GDGlobals;
    public final player : PlayerComposite;
    public var volume : Int;
    public var volumeFraction : Float = 0.0;
    public var paused : Bool = false;
    public var spatial : Bool = false;
    public var x : Float = 0.0;
    public var y : Float = 0.0;
    public var z : Float = 0.0;
    public function setVolume(volume : Int) : Void {
        this.volume = volume;
        if (!this.spatial) {
            this.jouter.setPlaybackVolume(this.player, volume);
            return;
        }
        final dx : Float = this.x- jre.lang.JavaNumber.toFloat(this.jouter.listenerX);
        final dy : Float = this.y- jre.lang.JavaNumber.toFloat(this.jouter.listenerY);
        final dz : Float = this.z- jre.lang.JavaNumber.toFloat(this.jouter.listenerZ);
        final distance : Float = Math.sqrt(dx * dx + dy * dy + dz * dz);
        final horizontal : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(dx, dz)
            );
        final pan : Float = (horizontal == 0.0 ? 0 : dx / horizontal);
        final level : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.promoted(volume * this.jouter.masterVolumeField) * this.jouter.soundShare)) /(10000.0 * jre.lang.JavaMath.dmax(1, distance));
        final angle : Float = jre.lang.JavaNumber.promoted((pan + 1.0)* jre.lang.JavaNumber.toFloat(Math.PI)) / 4.0;
        this.player.setVolume((jre.lang.JavaMath.roundD(level * Math.cos(angle))).low, (jre.lang.JavaMath.roundD(level * Math.sin(angle))).low);
    }

    public function new(jouter : GDGlobals, player : PlayerComposite, volume : Int) {
        this.jouter = jouter;
        this.player = player;
        this.volume = volume;
    }

}


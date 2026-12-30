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
import jre.util.jfunction.Predicate;

@:allow(org.allbinary.game.canvas) class GDGlobals_Anon_unloadAudio_1 implements Predicate<GDGlobals_Channel> {
    public var player : Player;
    public function new(player : Player) {
        this.player = player;
    }

    public function test(channel : GDGlobals_Channel) : Bool {
        return channel.player == player;
    }

}


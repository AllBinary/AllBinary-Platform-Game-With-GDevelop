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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/animation/IndexedAnimation.dart';
import 'package:allbinary/org/allbinary/animation/IndexedAnimationBehavior.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/game/layer/GDAnimationBehaviorBase.dart';

class GDIndividualAnimationBehavior extends GDAnimationBehaviorBase {
    static final GDIndividualAnimationBehavior instance = GDIndividualAnimationBehavior();
    

    static GDIndividualAnimationBehavior getInstance() {
        return GDIndividualAnimationBehavior.instance;
    }
    

    static bool hasAnimationEnded(IndexedAnimation current) {
        if (!current.isLastFrame() || !((current.getAnimationBehavior() is IndexedAnimationBehavior))) {
            return false;
        }
        final IndexedAnimationBehavior behavior = jJavaCast<IndexedAnimationBehavior>(current.getAnimationBehavior());
        return behavior.loopTotal >= 0 && behavior.elapsedTime >= behavior.frameDelayTime;
    }
    

    @override
    void animate(covariant GDObject gdObject, covariant List<IndexedAnimation?> initIndexedAnimationInterfaceArray, int timeDelta) {
        try {
            if (timeDelta <= 0 || gdObject.timeScale == 0.0) {
                return;
            }
            final IndexedAnimation indexedAnimation = initIndexedAnimationInterfaceArray[gdObject.animation]!;
            final int expected = gdObject.animationFrameCount();
            if (expected > 0 && expected != indexedAnimation.getSize()) {
                return;
            }
            final IndexedAnimationBehavior timing = jJavaCast<IndexedAnimationBehavior>(indexedAnimation.getAnimationBehavior());
            final bool forward = gdObject.timeScale > 0.0;
            final bool looping = timing.loopTotal < 0;
            final int delay = timing.frameDelayTime;
            final int scaledDelta = JMath.round((timeDelta).toDouble() * (gdObject.timeScale).abs());
            final int elapsed = JMath.minInt(timing.elapsedTime, Long.MAX_VALUE - scaledDelta) + scaledDelta;
            int steps = (delay > 0 ? elapsed ~/ delay : 1);
            timing.elapsedTime = (delay > 0 ? (elapsed).remainder(delay) : 0);
            final int size = indexedAnimation.getSize();
            if (looping && size > 0) {
                steps = (steps).remainder(size);
            } else {
                steps = JMath.minInt(steps, (1 > size ? 1 : size));
            }
            while (steps > 0) {
                if (!looping && forward && indexedAnimation.isLastFrame()) {
                    timing.elapsedTime = delay;
                    break;
                }
                if (forward) {
                    indexedAnimation.nextFrame();
                } else {
                    indexedAnimation.previousFrame();
                }
                steps--;
            }
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic e = jcaught;
            final CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "animate", e);
            }
        }
    }
}


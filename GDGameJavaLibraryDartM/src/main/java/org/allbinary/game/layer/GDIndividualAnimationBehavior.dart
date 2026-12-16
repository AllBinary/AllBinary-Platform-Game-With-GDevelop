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
    

    @override
    void animate(covariant GDObject gdObject, covariant List<IndexedAnimation?> initIndexedAnimationInterfaceArray, int timeDelta) {
        try {
            final IndexedAnimation indexedAnimation = initIndexedAnimationInterfaceArray[gdObject.animation]!;
            final IndexedAnimationBehavior indexedAnimationBehavior = jJavaCast<IndexedAnimationBehavior>(indexedAnimation.getAnimationBehavior());
            if (indexedAnimationBehavior.loopTotal < 0 || !indexedAnimation.isLastFrame()) {
                indexedAnimationBehavior.elapsedTime += (timeDelta) as int;
                if (indexedAnimationBehavior.elapsedTime > (indexedAnimationBehavior.frameDelayTime / (gdObject.timeScale).abs())) {
                    indexedAnimationBehavior.elapsedTime = 0;
                    if (gdObject.timeScale > 0.0) {
                        indexedAnimation.nextFrame();
                    } else {
                        indexedAnimation.previousFrame();
                    }
                }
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


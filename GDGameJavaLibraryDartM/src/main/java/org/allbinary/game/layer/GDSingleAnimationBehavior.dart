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
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/game/layer/GDAnimationBehaviorBase.dart';

class GDSingleAnimationBehavior extends GDAnimationBehaviorBase {
    static final GDSingleAnimationBehavior instance = GDSingleAnimationBehavior();
    int elapsedTime = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDSingleAnimationBehavior() {
    this.elapsedTime = 0;
    }

    GDSingleAnimationBehavior() {
        this.initFieldsGDSingleAnimationBehavior();
    }
    

    static GDSingleAnimationBehavior getInstance() {
        return GDSingleAnimationBehavior.instance;
    }
    

    @override
    void animate(covariant GDObject gdObject, covariant List<IndexedAnimation?> initIndexedAnimationInterfaceArray, int timeDelta) {
        try {
            this.elapsedTime += (timeDelta) as int;
            if (this.elapsedTime > 200) {
                this.elapsedTime = (this.elapsedTime - 200) as int;
                initIndexedAnimationInterfaceArray[gdObject.animation]!.nextFrame();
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


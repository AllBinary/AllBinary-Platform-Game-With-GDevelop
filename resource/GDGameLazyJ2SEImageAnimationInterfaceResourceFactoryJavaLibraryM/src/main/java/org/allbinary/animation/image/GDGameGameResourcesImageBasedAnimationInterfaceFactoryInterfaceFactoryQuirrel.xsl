<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
 */
// Generated Code Do Not Modify
// package org.allbinary.animation.image

::GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory &lt;- class(::BaseResourceAnimationInterfaceFactoryInterfaceFactory) {
    static jclassname = "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    stringUtil = null;
    pointFactory = null;
    specialAnimationResources = null;
    scale = 0.0;
    halfScale = 0.0;
    scaleTouchButtons = 0.0;
    animationScale = 0;
    NaN = 0;
    angleIncrement = 0;
    sequenceArray = null;

    function initFields_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() {
        this.stringUtil = ::StringUtil.getInstance_0();
        this.pointFactory = ::PointFactory.getInstance_0();
        this.specialAnimationResources = ::GD0SpecialAnimationResources.getInstance_0();
        this.scale = ::GD0LayoutUtil.getInstance_0().scale;
        this.halfScale = ::jtofloat(((this.scale) / (2.0).tofloat()));
        this.scaleTouchButtons = 1.0;
        this.animationScale = 1;
        this.NaN = 0;
        this.angleIncrement = 1;
        this.sequenceArray = [::jint(-1)];
    }
    

    function jinit_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_0() {
        ::BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4.call(this, "Game Image Animations", ::StdUtil.getInstance_0().createHashtable_0(), ::StdUtil.getInstance_0().createHashtable_0(), ::StdUtil.getInstance_0().createHashtable_0());
        this.initFields_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory();
        return this;
    }
    

    function init_1(level) {
        this.init_2(::ImageCacheFactory.getInstance_0(), level);
    }
    

    function init_2(imageCache, level) {
        if (this.isInitialized_0()) {
            return;
        }
        try {
            local gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
            this.addInvader1SpriteAnimations_1(imageCache);
            this.addInvader2SpriteAnimations_1(imageCache);
            this.addInvader3SpriteAnimations_1(imageCache);
            this.addShipSpriteAnimations_1(imageCache);
            this.addBackgroundSpriteAnimations_1(imageCache);
            this.addBulletSpriteAnimations_1(imageCache);
            this.addLeftSpriteAnimations_1(imageCache);
            this.addRightSpriteAnimations_1(imageCache);
            this.addFireSpriteAnimations_1(imageCache);
            this.addScoreTEXTTextObjectAnimations_1(imageCache);
            this.addScoreNUMTextObjectAnimations_1(imageCache);
            this.addUFOSpriteAnimations_1(imageCache);
            this.addBombSpriteAnimations_1(imageCache);
            this.addCountTextObjectAnimations_1(imageCache);
            this.addBombTextNUMTextObjectAnimations_1(imageCache);
            this.addBaseSpriteAnimations_1(imageCache);
            ::GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_3(this.getHashtable_0(), this.getRectangleHashtable_0(), this.getRectangleArrayOfArraysHashtable_0()).init_1(::jint(-1));
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        ::BaseResourceAnimationInterfaceFactoryInterfaceFactory.init_1.call(this, level);
    }
    

    function addInvader1SpriteAnimations_1(imageCache) {
        local Invader1ImageArray = imageCache.getHashtableP_0().get_1(this.specialAnimationResources.INVADER1_IMAGE_ARRAY_NAME);
        if ((Invader1ImageArray == null)) {
            throw ::Exception().jinit_Exception_1("Invader1ImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF_3("Invader1ImageArray found", this, this.commonStrings.INIT);
        }
        local Invader1AnimationInterfaceFactoryInterfaceArray = [::LazyImageRotationAnimationFactory().jinit_LazyImageRotationAnimationFactory_3(1, 0, ::AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(Invader1ImageArray[0], Invader1ImageArray[0].getWidth_0(), Invader1ImageArray[0].getHeight_0(), this.angleIncrement, ::IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(::jint(-1), 1000), true))];
        local Invader1ProceduralAnimationInterfaceFactoryInterfaceArray = ::jnewarray(0, null);
        this.add_2(this.specialAnimationResources.INVADER1_ANIMATION_NAME, ::AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(Invader1AnimationInterfaceFactoryInterfaceArray));
        this.add_2(this.specialAnimationResources.INVADER1_PROCEDURAL_ANIMATION_NAME, ::BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(Invader1ProceduralAnimationInterfaceFactoryInterfaceArray));
        local Invader1LayerInfo = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(0, 0), Invader1ImageArray[0].getHeight_0(), Invader1ImageArray[0].getHeight_0());
        this.addRectangle_2(this.specialAnimationResources.INVADER1_RECTANGLE_NAME, Invader1LayerInfo);
    }
    

    function addInvader2SpriteAnimations_1(imageCache) {
        local Invader2ImageArray = imageCache.getHashtableP_0().get_1(this.specialAnimationResources.INVADER2_IMAGE_ARRAY_NAME);
        if ((Invader2ImageArray == null)) {
            throw ::Exception().jinit_Exception_1("Invader2ImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF_3("Invader2ImageArray found", this, this.commonStrings.INIT);
        }
        local Invader2AnimationInterfaceFactoryInterfaceArray = [::LazyImageRotationAnimationFactory().jinit_LazyImageRotationAnimationFactory_3(1, 1, ::AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(Invader2ImageArray[0], Invader2ImageArray[0].getWidth_0(), Invader2ImageArray[0].getHeight_0(), this.angleIncrement, ::IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(1, 1000), true))];
        local Invader2ProceduralAnimationInterfaceFactoryInterfaceArray = ::jnewarray(0, null);
        this.add_2(this.specialAnimationResources.INVADER2_ANIMATION_NAME, ::AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(Invader2AnimationInterfaceFactoryInterfaceArray));
        this.add_2(this.specialAnimationResources.INVADER2_PROCEDURAL_ANIMATION_NAME, ::BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(Invader2ProceduralAnimationInterfaceFactoryInterfaceArray));
        local Invader2LayerInfo = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(0, 0), Invader2ImageArray[0].getHeight_0(), Invader2ImageArray[0].getHeight_0());
        this.addRectangle_2(this.specialAnimationResources.INVADER2_RECTANGLE_NAME, Invader2LayerInfo);
        local rectangleArrayOfArrays = ::jnewarray2(1, 360, null);
        local hackScale = this.scale;
        local Invader21CollisionMask = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(::jd2i((::jtofloat(0.0 * hackScale))), ::jd2i((::jtofloat(0.0 * hackScale)))), ::jd2i((::jtofloat(::jtofloat((::jint(48 - 0))) * hackScale))), ::jd2i((::jtofloat(::jtofloat((::jint(48 - 0))) * hackScale))));
        for (local index2 = 0; (index2 &lt; 1); index2++) {
            for (local index = 0; (index &lt; 360); index++) {
                rectangleArrayOfArrays[index2][index] = Invader21CollisionMask;
            }
        }
        this.addRectangleArrayOfArrays_2(this.specialAnimationResources.INVADER2_ANIMATION_NAME, rectangleArrayOfArrays);
    }
    

    function addInvader3SpriteAnimations_1(imageCache) {
        local Invader3ImageArray = imageCache.getHashtableP_0().get_1(this.specialAnimationResources.INVADER3_IMAGE_ARRAY_NAME);
        if ((Invader3ImageArray == null)) {
            throw ::Exception().jinit_Exception_1("Invader3ImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF_3("Invader3ImageArray found", this, this.commonStrings.INIT);
        }
        local Invader3AnimationInterfaceFactoryInterfaceArray = [::LazyImageRotationAnimationFactory().jinit_LazyImageRotationAnimationFactory_3(1, 2, ::AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(Invader3ImageArray[0], Invader3ImageArray[0].getWidth_0(), Invader3ImageArray[0].getHeight_0(), this.angleIncrement, ::IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(1, 1000), true))];
        local Invader3ProceduralAnimationInterfaceFactoryInterfaceArray = ::jnewarray(0, null);
        this.add_2(this.specialAnimationResources.INVADER3_ANIMATION_NAME, ::AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(Invader3AnimationInterfaceFactoryInterfaceArray));
        this.add_2(this.specialAnimationResources.INVADER3_PROCEDURAL_ANIMATION_NAME, ::BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(Invader3ProceduralAnimationInterfaceFactoryInterfaceArray));
        local Invader3LayerInfo = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(0, 0), Invader3ImageArray[0].getHeight_0(), Invader3ImageArray[0].getHeight_0());
        this.addRectangle_2(this.specialAnimationResources.INVADER3_RECTANGLE_NAME, Invader3LayerInfo);
        local rectangleArrayOfArrays = ::jnewarray2(1, 360, null);
        local hackScale = this.scale;
        local Invader31CollisionMask = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(::jd2i((::jtofloat(0.0 * hackScale))), ::jd2i((::jtofloat(0.0 * hackScale)))), ::jd2i((::jtofloat(::jtofloat((::jint(48 - 0))) * hackScale))), ::jd2i((::jtofloat(::jtofloat((::jint(48 - 0))) * hackScale))));
        for (local index2 = 0; (index2 &lt; 1); index2++) {
            for (local index = 0; (index &lt; 360); index++) {
                rectangleArrayOfArrays[index2][index] = Invader31CollisionMask;
            }
        }
        this.addRectangleArrayOfArrays_2(this.specialAnimationResources.INVADER3_ANIMATION_NAME, rectangleArrayOfArrays);
    }
    

    function addShipSpriteAnimations_1(imageCache) {
        local ShipImageArray = imageCache.getHashtableP_0().get_1(this.specialAnimationResources.SHIP_IMAGE_ARRAY_NAME);
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        if ((ShipImageArray == null)) {
            throw ::Exception().jinit_Exception_1("ShipImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF_3("ShipImageArray found", this, this.commonStrings.INIT);
        }
        local ShipAnimationInterfaceFactoryInterfaceArray = [::LazyImageRotationAnimationFactory().jinit_LazyImageRotationAnimationFactory_3(1, 3, ::AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(ShipImageArray[0], ShipImageArray[0].getWidth_0(), ShipImageArray[0].getHeight_0(), this.angleIncrement, ::IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(1, 1000), true))];
        local ShipProceduralAnimationInterfaceFactoryInterfaceArray = ::jnewarray(0, null);
        this.add_2(this.specialAnimationResources.SHIP_ANIMATION_NAME, ::AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(ShipAnimationInterfaceFactoryInterfaceArray));
        this.add_2(this.specialAnimationResources.SHIP_PROCEDURAL_ANIMATION_NAME, ::BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(ShipProceduralAnimationInterfaceFactoryInterfaceArray));
        local ShipLayerInfo = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(0, 0), ShipImageArray[0].getWidth_0(), ShipImageArray[0].getHeight_0());
        this.addRectangle_2(this.specialAnimationResources.SHIP_RECTANGLE_NAME, ShipLayerInfo);
    }
    

    function addBackgroundSpriteAnimations_1(imageCache) {
        local BackgroundImageArray = imageCache.getHashtableP_0().get_1(this.specialAnimationResources.BACKGROUND_IMAGE_ARRAY_NAME);
        if ((BackgroundImageArray == null)) {
            throw ::Exception().jinit_Exception_1("BackgroundImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF_3("BackgroundImageArray found", this, this.commonStrings.INIT);
        }
        local BackgroundAnimationInterfaceFactoryInterfaceArray = [::GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1().jinit_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1_3(1, 4, ::AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(BackgroundImageArray[0], BackgroundImageArray[0].getWidth_0(), BackgroundImageArray[0].getHeight_0(), this.angleIncrement, ::IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(1, 1000), true))];
        local BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = ::jnewarray(0, null);
        this.add_2(this.specialAnimationResources.BACKGROUND_ANIMATION_NAME, ::AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(BackgroundAnimationInterfaceFactoryInterfaceArray));
        this.add_2(this.specialAnimationResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME, ::BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(BackgroundProceduralAnimationInterfaceFactoryInterfaceArray));
        local BackgroundLayerInfo = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(0, 0), 1000, 600);
        this.addRectangle_2(this.specialAnimationResources.BACKGROUND_RECTANGLE_NAME, BackgroundLayerInfo);
        local rectangleArrayOfArrays = ::jnewarray2(1, 360, null);
        local autoScale = ::jtofloat(1.0);
        local newX = ::jtofloat(((::jtofloat(::jtofloat(::jtofloat(BackgroundLayerInfo.getWidth_0()) * ::jtofloat(1.44)) - ::jtofloat(BackgroundLayerInfo.getWidth_0()))) / (2.0).tofloat()));
        local newY = ::jtofloat(((::jtofloat(::jtofloat(::jtofloat(BackgroundLayerInfo.getHeight_0()) * ::jtofloat(1.44)) - ::jtofloat(BackgroundLayerInfo.getHeight_0()))) / (2.0).tofloat()));
        local BackgroundRotationCollisionMask = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(::jd2i((::jtofloat(::jtofloat(newX * 3.0) * autoScale))), ::jd2i((::jtofloat(::jtofloat(newY * 3.0) * autoScale)))), ::jd2i((::jtofloat(::jtofloat(::jint(BackgroundLayerInfo.getWidth_0() * 3)) * autoScale))), ::jd2i((::jtofloat(::jtofloat(::jint(BackgroundLayerInfo.getHeight_0() * 3)) * autoScale))));
        for (local index2 = 0; (index2 &lt; 1); index2++) {
            for (local index = 0; (index &lt; 360); index++) {
                rectangleArrayOfArrays[index2][index] = BackgroundRotationCollisionMask;
            }
        }
        this.addRectangleArrayOfArrays_2(this.specialAnimationResources.BACKGROUND_ANIMATION_NAME, rectangleArrayOfArrays);
    }
    

    function addBulletSpriteAnimations_1(imageCache) {
        local BulletImageArray = imageCache.getHashtableP_0().get_1(this.specialAnimationResources.BULLET_IMAGE_ARRAY_NAME);
        if ((BulletImageArray == null)) {
            throw ::Exception().jinit_Exception_1("BulletImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF_3("BulletImageArray found", this, this.commonStrings.INIT);
        }
        local BulletAnimationInterfaceFactoryInterfaceArray = [::LazyImageRotationAnimationFactory().jinit_LazyImageRotationAnimationFactory_3(1, 5, ::AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(BulletImageArray[0], BulletImageArray[0].getWidth_0(), BulletImageArray[0].getHeight_0(), this.angleIncrement, ::IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(1, 1000), true))];
        local BulletProceduralAnimationInterfaceFactoryInterfaceArray = ::jnewarray(0, null);
        this.add_2(this.specialAnimationResources.BULLET_ANIMATION_NAME, ::AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(BulletAnimationInterfaceFactoryInterfaceArray));
        this.add_2(this.specialAnimationResources.BULLET_PROCEDURAL_ANIMATION_NAME, ::BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(BulletProceduralAnimationInterfaceFactoryInterfaceArray));
        local BulletLayerInfo = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(0, 0), BulletImageArray[0].getHeight_0(), BulletImageArray[0].getHeight_0());
        this.addRectangle_2(this.specialAnimationResources.BULLET_RECTANGLE_NAME, BulletLayerInfo);
        local rectangleArrayOfArrays = ::jnewarray2(1, 360, null);
        local hackScale = this.scale;
        local Bullet1CollisionMask = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(::jd2i((::jtofloat(0.0 * hackScale))), ::jd2i((::jtofloat(0.0 * hackScale)))), ::jd2i((::jtofloat(::jtofloat((::jint(8 - 0))) * hackScale))), ::jd2i((::jtofloat(::jtofloat((::jint(8 - 0))) * hackScale))));
        for (local index2 = 0; (index2 &lt; 1); index2++) {
            for (local index = 0; (index &lt; 360); index++) {
                rectangleArrayOfArrays[index2][index] = Bullet1CollisionMask;
            }
        }
        this.addRectangleArrayOfArrays_2(this.specialAnimationResources.BULLET_ANIMATION_NAME, rectangleArrayOfArrays);
    }
    

    function addLeftSpriteAnimations_1(imageCache) {
        local LeftImageArray = imageCache.getHashtableP_0().get_1(this.specialAnimationResources.LEFT_IMAGE_ARRAY_NAME);
        if ((LeftImageArray == null)) {
            throw ::Exception().jinit_Exception_1("LeftImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF_3("LeftImageArray found", this, this.commonStrings.INIT);
        }
        local LeftAnimationInterfaceFactoryInterfaceArray = [::LazyImageRotationAnimationFactory().jinit_LazyImageRotationAnimationFactory_3(1, 6, ::AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(LeftImageArray[0], LeftImageArray[0].getWidth_0(), LeftImageArray[0].getHeight_0(), this.angleIncrement, ::IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(1, 1000), true))];
        local LeftProceduralAnimationInterfaceFactoryInterfaceArray = ::jnewarray(0, null);
        this.add_2(this.specialAnimationResources.LEFT_ANIMATION_NAME, ::AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(LeftAnimationInterfaceFactoryInterfaceArray));
        this.add_2(this.specialAnimationResources.LEFT_PROCEDURAL_ANIMATION_NAME, ::BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(LeftProceduralAnimationInterfaceFactoryInterfaceArray));
        local LeftLayerInfo = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(0, 0), 128, 128);
        this.addRectangle_2(this.specialAnimationResources.LEFT_RECTANGLE_NAME, LeftLayerInfo);
        local rectangleArrayOfArrays = ::jnewarray2(1, 360, null);
        local autoScale = ::jtofloat(1.0);
        local newX = ::jtofloat(((::jtofloat(::jtofloat(::jtofloat(LeftLayerInfo.getWidth_0()) * ::jtofloat(1.44)) - ::jtofloat(LeftLayerInfo.getWidth_0()))) / (2.0).tofloat()));
        local newY = ::jtofloat(((::jtofloat(::jtofloat(::jtofloat(LeftLayerInfo.getHeight_0()) * ::jtofloat(1.44)) - ::jtofloat(LeftLayerInfo.getHeight_0()))) / (2.0).tofloat()));
        local LeftRotationCollisionMask = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(::jd2i((::jtofloat(::jtofloat(newX * 3.0) * autoScale))), ::jd2i((::jtofloat(::jtofloat(newY * 3.0) * autoScale)))), ::jd2i((::jtofloat(::jtofloat(::jint(LeftLayerInfo.getWidth_0() * 3)) * autoScale))), ::jd2i((::jtofloat(::jtofloat(::jint(LeftLayerInfo.getHeight_0() * 3)) * autoScale))));
        for (local index2 = 0; (index2 &lt; 1); index2++) {
            for (local index = 0; (index &lt; 360); index++) {
                rectangleArrayOfArrays[index2][index] = LeftRotationCollisionMask;
            }
        }
        this.addRectangleArrayOfArrays_2(this.specialAnimationResources.LEFT_ANIMATION_NAME, rectangleArrayOfArrays);
    }
    

    function addRightSpriteAnimations_1(imageCache) {
        local RightImageArray = imageCache.getHashtableP_0().get_1(this.specialAnimationResources.RIGHT_IMAGE_ARRAY_NAME);
        if ((RightImageArray == null)) {
            throw ::Exception().jinit_Exception_1("RightImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF_3("RightImageArray found", this, this.commonStrings.INIT);
        }
        local RightAnimationInterfaceFactoryInterfaceArray = [::LazyImageRotationAnimationFactory().jinit_LazyImageRotationAnimationFactory_3(1, 7, ::AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(RightImageArray[0], RightImageArray[0].getWidth_0(), RightImageArray[0].getHeight_0(), this.angleIncrement, ::IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(1, 1000), true))];
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        local RightProceduralAnimationInterfaceFactoryInterfaceArray = ::jnewarray(0, null);
        this.add_2(this.specialAnimationResources.RIGHT_ANIMATION_NAME, ::AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(RightAnimationInterfaceFactoryInterfaceArray));
        this.add_2(this.specialAnimationResources.RIGHT_PROCEDURAL_ANIMATION_NAME, ::BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(RightProceduralAnimationInterfaceFactoryInterfaceArray));
        local RightLayerInfo = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(0, 0), 128, 128);
        this.addRectangle_2(this.specialAnimationResources.RIGHT_RECTANGLE_NAME, RightLayerInfo);
        local rectangleArrayOfArrays = ::jnewarray2(1, 360, null);
        local hackScale = this.scale;
        local Right1CollisionMask = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(::jd2i((::jtofloat(0.0 * hackScale))), ::jd2i((::jtofloat(0.0 * hackScale)))), ::jd2i((::jtofloat(::jtofloat((::jint(512 - 0))) * hackScale))), ::jd2i((::jtofloat(::jtofloat((::jint(512 - 0))) * hackScale))));
        for (local index2 = 0; (index2 &lt; 1); index2++) {
            for (local index = 0; (index &lt; 360); index++) {
                rectangleArrayOfArrays[index2][index] = Right1CollisionMask;
            }
        }
        this.addRectangleArrayOfArrays_2(this.specialAnimationResources.RIGHT_ANIMATION_NAME, rectangleArrayOfArrays);
    }
    

    function addFireSpriteAnimations_1(imageCache) {
        local FireImageArray = imageCache.getHashtableP_0().get_1(this.specialAnimationResources.FIRE_IMAGE_ARRAY_NAME);
        if ((FireImageArray == null)) {
            throw ::Exception().jinit_Exception_1("FireImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF_3("FireImageArray found", this, this.commonStrings.INIT);
        }
        local FireAnimationInterfaceFactoryInterfaceArray = [::LazyImageRotationAnimationFactory().jinit_LazyImageRotationAnimationFactory_3(1, 8, ::AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(FireImageArray[0], FireImageArray[0].getWidth_0(), FireImageArray[0].getHeight_0(), this.angleIncrement, ::IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(1, 1000), true))];
        local FireProceduralAnimationInterfaceFactoryInterfaceArray = ::jnewarray(0, null);
        this.add_2(this.specialAnimationResources.FIRE_ANIMATION_NAME, ::AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(FireAnimationInterfaceFactoryInterfaceArray));
        this.add_2(this.specialAnimationResources.FIRE_PROCEDURAL_ANIMATION_NAME, ::BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(FireProceduralAnimationInterfaceFactoryInterfaceArray));
        local FireLayerInfo = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(0, 0), 128, 128);
        this.addRectangle_2(this.specialAnimationResources.FIRE_RECTANGLE_NAME, FireLayerInfo);
        local rectangleArrayOfArrays = ::jnewarray2(1, 360, null);
        local autoScale = ::jtofloat(1.0);
        local newX = ::jtofloat(((::jtofloat(::jtofloat(::jtofloat(FireLayerInfo.getWidth_0()) * ::jtofloat(1.44)) - ::jtofloat(FireLayerInfo.getWidth_0()))) / (2.0).tofloat()));
        local newY = ::jtofloat(((::jtofloat(::jtofloat(::jtofloat(FireLayerInfo.getHeight_0()) * ::jtofloat(1.44)) - ::jtofloat(FireLayerInfo.getHeight_0()))) / (2.0).tofloat()));
        local FireRotationCollisionMask = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(::jd2i((::jtofloat(::jtofloat(newX * 3.0) * autoScale))), ::jd2i((::jtofloat(::jtofloat(newY * 3.0) * autoScale)))), ::jd2i((::jtofloat(::jtofloat(::jint(FireLayerInfo.getWidth_0() * 3)) * autoScale))), ::jd2i((::jtofloat(::jtofloat(::jint(FireLayerInfo.getHeight_0() * 3)) * autoScale))));
        for (local index2 = 0; (index2 &lt; 1); index2++) {
            for (local index = 0; (index &lt; 360); index++) {
                rectangleArrayOfArrays[index2][index] = FireRotationCollisionMask;
            }
        }
        this.addRectangleArrayOfArrays_2(this.specialAnimationResources.FIRE_ANIMATION_NAME, rectangleArrayOfArrays);
    }
    

    function addScoreTEXTTextObjectAnimations_1(imageCache) {
        local ScoreTEXTTextAnimationSize = ((::jint(20 * 3) / 2));
        local ScoreTEXTAnimationInterfaceFactoryInterfaceArray = [::CustomTextAnimationFactory().jinit_CustomTextAnimationFactory_3("SCORE:", ScoreTEXTTextAnimationSize, ::AnimationBehaviorFactory.getInstance_0())];
        local ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray = ::jnewarray(0, null);
        this.add_2(this.specialAnimationResources.SCORETEXT_ANIMATION_NAME, ::AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(ScoreTEXTAnimationInterfaceFactoryInterfaceArray));
        this.add_2(this.specialAnimationResources.SCORETEXT_PROCEDURAL_ANIMATION_NAME, ::BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray));
        local ScoreTEXTLayerInfo = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(0, 0), ::jint(ScoreTEXTTextAnimationSize * (::jint(12 - 1))), ScoreTEXTTextAnimationSize);
        this.addRectangle_2(this.specialAnimationResources.SCORETEXT_RECTANGLE_NAME, ScoreTEXTLayerInfo);
    }
    

    function addScoreNUMTextObjectAnimations_1(imageCache) {
        local ScoreNUMTextAnimationSize = ((::jint(20 * 3) / 2));
        local ScoreNUMAnimationInterfaceFactoryInterfaceArray = [::CustomTextAnimationFactory().jinit_CustomTextAnimationFactory_3("00000", ScoreNUMTextAnimationSize, ::AnimationBehaviorFactory.getInstance_0())];
        local ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray = ::jnewarray(0, null);
        this.add_2(this.specialAnimationResources.SCORENUM_ANIMATION_NAME, ::AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(ScoreNUMAnimationInterfaceFactoryInterfaceArray));
        this.add_2(this.specialAnimationResources.SCORENUM_PROCEDURAL_ANIMATION_NAME, ::BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray));
        local ScoreNUMLayerInfo = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(0, 0), ::jint(ScoreNUMTextAnimationSize * (::jint(12 - 1))), ScoreNUMTextAnimationSize);
        this.addRectangle_2(this.specialAnimationResources.SCORENUM_RECTANGLE_NAME, ScoreNUMLayerInfo);
    }
    

    function addUFOSpriteAnimations_1(imageCache) {
        local UFOImageArray = imageCache.getHashtableP_0().get_1(this.specialAnimationResources.UFO_IMAGE_ARRAY_NAME);
        if ((UFOImageArray == null)) {
            throw ::Exception().jinit_Exception_1("UFOImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF_3("UFOImageArray found", this, this.commonStrings.INIT);
        }
        local UFOAnimationInterfaceFactoryInterfaceArray = [::LazyImageRotationAnimationFactory().jinit_LazyImageRotationAnimationFactory_3(1, 11, ::AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(UFOImageArray[0], UFOImageArray[0].getWidth_0(), UFOImageArray[0].getHeight_0(), this.angleIncrement, ::IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(1, 1000), true))];
        local UFOProceduralAnimationInterfaceFactoryInterfaceArray = ::jnewarray(0, null);
        this.add_2(this.specialAnimationResources.UFO_ANIMATION_NAME, ::AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(UFOAnimationInterfaceFactoryInterfaceArray));
        this.add_2(this.specialAnimationResources.UFO_PROCEDURAL_ANIMATION_NAME, ::BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(UFOProceduralAnimationInterfaceFactoryInterfaceArray));
        local UFOLayerInfo = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(0, 0), UFOImageArray[0].getHeight_0(), UFOImageArray[0].getHeight_0());
        this.addRectangle_2(this.specialAnimationResources.UFO_RECTANGLE_NAME, UFOLayerInfo);
        local rectangleArrayOfArrays = ::jnewarray2(1, 360, null);
        local hackScale = this.scale;
        local UFO1CollisionMask = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(::jd2i((::jtofloat(0.0 * hackScale))), ::jd2i((::jtofloat(0.0 * hackScale)))), ::jd2i((::jtofloat(::jtofloat((::jint(64 - 0))) * hackScale))), ::jd2i((::jtofloat(::jtofloat((::jint(64 - 0))) * hackScale))));
        for (local index2 = 0; (index2 &lt; 1); index2++) {
            for (local index = 0; (index &lt; 360); index++) {
                rectangleArrayOfArrays[index2][index] = UFO1CollisionMask;
            }
        }
        this.addRectangleArrayOfArrays_2(this.specialAnimationResources.UFO_ANIMATION_NAME, rectangleArrayOfArrays);
    }
    

    function addBombSpriteAnimations_1(imageCache) {
        local BombImageArray = imageCache.getHashtableP_0().get_1(this.specialAnimationResources.BOMB_IMAGE_ARRAY_NAME);
        if ((BombImageArray == null)) {
            throw ::Exception().jinit_Exception_1("BombImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF_3("BombImageArray found", this, this.commonStrings.INIT);
        }
        local BombAnimationInterfaceFactoryInterfaceArray = [::LazyImageRotationAnimationFactory().jinit_LazyImageRotationAnimationFactory_3(1, 12, ::AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(BombImageArray[0], BombImageArray[0].getWidth_0(), BombImageArray[0].getHeight_0(), this.angleIncrement, ::IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(1, 1000), true))];
        local BombProceduralAnimationInterfaceFactoryInterfaceArray = ::jnewarray(0, null);
        this.add_2(this.specialAnimationResources.BOMB_ANIMATION_NAME, ::AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(BombAnimationInterfaceFactoryInterfaceArray));
        this.add_2(this.specialAnimationResources.BOMB_PROCEDURAL_ANIMATION_NAME, ::BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(BombProceduralAnimationInterfaceFactoryInterfaceArray));
        local BombLayerInfo = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(0, 0), BombImageArray[0].getHeight_0(), BombImageArray[0].getHeight_0());
        this.addRectangle_2(this.specialAnimationResources.BOMB_RECTANGLE_NAME, BombLayerInfo);
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        local rectangleArrayOfArrays = ::jnewarray2(1, 360, null);
        local hackScale = this.scale;
        local Bomb1CollisionMask = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(::jd2i((::jtofloat(0.0 * hackScale))), ::jd2i((::jtofloat(0.0 * hackScale)))), ::jd2i((::jtofloat(::jtofloat((::jint(16 - 0))) * hackScale))), ::jd2i((::jtofloat(::jtofloat((::jint(16 - 0))) * hackScale))));
        for (local index2 = 0; (index2 &lt; 1); index2++) {
            for (local index = 0; (index &lt; 360); index++) {
                rectangleArrayOfArrays[index2][index] = Bomb1CollisionMask;
            }
        }
        this.addRectangleArrayOfArrays_2(this.specialAnimationResources.BOMB_ANIMATION_NAME, rectangleArrayOfArrays);
    }
    

    function addCountTextObjectAnimations_1(imageCache) {
        local CountTextAnimationSize = ((::jint(20 * 3) / 2));
        local CountAnimationInterfaceFactoryInterfaceArray = [::CustomTextAnimationFactory().jinit_CustomTextAnimationFactory_3("24", CountTextAnimationSize, ::AnimationBehaviorFactory.getInstance_0())];
        local CountProceduralAnimationInterfaceFactoryInterfaceArray = ::jnewarray(0, null);
        this.add_2(this.specialAnimationResources.COUNT_ANIMATION_NAME, ::AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(CountAnimationInterfaceFactoryInterfaceArray));
        this.add_2(this.specialAnimationResources.COUNT_PROCEDURAL_ANIMATION_NAME, ::BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(CountProceduralAnimationInterfaceFactoryInterfaceArray));
        local CountLayerInfo = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(0, 0), ::jint(CountTextAnimationSize * (::jint(12 - 1))), CountTextAnimationSize);
        this.addRectangle_2(this.specialAnimationResources.COUNT_RECTANGLE_NAME, CountLayerInfo);
    }
    

    function addBombTextNUMTextObjectAnimations_1(imageCache) {
        local BombTextNUMTextAnimationSize = ((::jint(20 * 3) / 2));
        local BombTextNUMAnimationInterfaceFactoryInterfaceArray = [::CustomTextAnimationFactory().jinit_CustomTextAnimationFactory_3("Text", BombTextNUMTextAnimationSize, ::AnimationBehaviorFactory.getInstance_0())];
        local BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray = ::jnewarray(0, null);
        this.add_2(this.specialAnimationResources.BOMBTEXTNUM_ANIMATION_NAME, ::AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(BombTextNUMAnimationInterfaceFactoryInterfaceArray));
        this.add_2(this.specialAnimationResources.BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME, ::BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray));
        local BombTextNUMLayerInfo = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(0, 0), ::jint(BombTextNUMTextAnimationSize * (::jint(12 - 1))), BombTextNUMTextAnimationSize);
        this.addRectangle_2(this.specialAnimationResources.BOMBTEXTNUM_RECTANGLE_NAME, BombTextNUMLayerInfo);
    }
    

    function addBaseSpriteAnimations_1(imageCache) {
        local BaseImageArray = imageCache.getHashtableP_0().get_1(this.specialAnimationResources.BASE_IMAGE_ARRAY_NAME);
        if ((BaseImageArray == null)) {
            throw ::Exception().jinit_Exception_1("BaseImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF_3("BaseImageArray found", this, this.commonStrings.INIT);
        }
        local BaseAnimationInterfaceFactoryInterfaceArray = [::LazyImageRotationAnimationFactory().jinit_LazyImageRotationAnimationFactory_3(1, 15, ::AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(BaseImageArray[0], BaseImageArray[0].getWidth_0(), BaseImageArray[0].getHeight_0(), this.angleIncrement, ::IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(1, 1000), true))];
        local BaseProceduralAnimationInterfaceFactoryInterfaceArray = ::jnewarray(0, null);
        this.add_2(this.specialAnimationResources.BASE_ANIMATION_NAME, ::AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(BaseAnimationInterfaceFactoryInterfaceArray));
        this.add_2(this.specialAnimationResources.BASE_PROCEDURAL_ANIMATION_NAME, ::BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(BaseProceduralAnimationInterfaceFactoryInterfaceArray));
        local BaseLayerInfo = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(0, 0), BaseImageArray[0].getHeight_0(), BaseImageArray[0].getHeight_0());
        this.addRectangle_2(this.specialAnimationResources.BASE_RECTANGLE_NAME, BaseLayerInfo);
        local rectangleArrayOfArrays = ::jnewarray2(1, 360, null);
        local hackScale = this.scale;
        local Base1CollisionMask = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(::jd2i((::jtofloat(0.0 * hackScale))), ::jd2i((::jtofloat(0.0 * hackScale)))), ::jd2i((::jtofloat(::jtofloat((::jint(5 - 0))) * hackScale))), ::jd2i((::jtofloat(::jtofloat((::jint(8 - 0))) * hackScale))));
        for (local index2 = 0; (index2 &lt; 1); index2++) {
            for (local index = 0; (index &lt; 360); index++) {
                rectangleArrayOfArrays[index2][index] = Base1CollisionMask;
            }
        }
        this.addRectangleArrayOfArrays_2(this.specialAnimationResources.BASE_ANIMATION_NAME, rectangleArrayOfArrays);
    }
    

    function isLoadingLevel_1(level) {
        if ((level == ::ResourceLoadingLevelFactory.getInstance_0().LOAD_GAME.getLevel_0())) {
            return true;
        } else {
            return ::BaseResourceAnimationInterfaceFactoryInterfaceFactory.isLoadingLevel_1.call(this, level);
        }
    }
    

    function isFeature_0() {
        local features = ::Features.getInstance_0();
        if (((features.isFeature_1(::GraphicsFeatureFactory.getInstance_0().IMAGE_GRAPHICS) &amp;&amp; features.isFeature_1(::GraphicsFeatureFactory.getInstance_0().IMAGE_TO_ARRAY_GRAPHICS)) &amp;&amp; !features.isDefault_1(::OpenGLFeatureFactory.getInstance_0().OPENGL))) {
            return true;
        } else {
            return false;
        }
    }
    

    function addRectangles_0() {
    }
}

::GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1 &lt;- class(::LazyImageRotationAnimationFactory) {
    static jclassname = "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";

    function initFields_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1() {
    }
        

        function jinit_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1_3(jarg0, jarg1, jarg2) {
            ::LazyImageRotationAnimationFactory.jinit_LazyImageRotationAnimationFactory_3.call(this, jarg0, jarg1, jarg2);
            this.initFields_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1();
            return this;
        }
        

        function setInitialScale_1(scaleProperties) {
            local scaleProperties1 = ::ScaleProperties().jinit_ScaleProperties_0();
            scaleProperties1.shouldScale = scaleProperties.shouldScale;
            scaleProperties1.scaleX = ::jtofloat((::jtofloat(scaleProperties.scaleX * 116.0) / (100.0).tofloat()));
            scaleProperties1.scaleY = ::jtofloat((::jtofloat(scaleProperties.scaleY * 116.0) / (100.0).tofloat()));
            scaleProperties1.scaleWidth = (::jint(scaleProperties.scaleWidth * 116) / 100);
            scaleProperties1.scaleHeight = (::jint(scaleProperties.scaleHeight * 116) / 100);
            ::LazyImageRotationAnimationFactory.setInitialScale_1.call(this, scaleProperties1);
        }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>/*
 *instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
 */
// Generated Code Do Not Modify
// package org.allbinary.animation.image

::GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory &lt;- class(::BaseResourceAnimationInterfaceFactoryInterfaceFactory) {
    static jclassname = "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    stringUtil = null;
    pointFactory = null;
    specialAnimationResources = null;
    scale = 0.0;
    halfScale = 0.0;
    scaleTouchButtons = 0.0;
    animationScale = 0;
    NaN = 0;
    angleIncrement = 0;
    sequenceArray = null;

    function initFields_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() {
        this.stringUtil = ::StringUtil.getInstance_0();
        this.pointFactory = ::PointFactory.getInstance_0();
        this.specialAnimationResources = ::GD1SpecialAnimationResources.getInstance_0();
        this.scale = ::GD1LayoutUtil.getInstance_0().scale;
        this.halfScale = ::jtofloat(((this.scale) / (2.0).tofloat()));
        this.scaleTouchButtons = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
        this.animationScale = 1;
        this.NaN = 0;
        this.angleIncrement = 1;
        this.sequenceArray = [::jint(-1)];
    }
    

    function jinit_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_0() {
        ::BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4.call(this, "Game Image Animations", ::StdUtil.getInstance_0().createHashtable_0(), ::StdUtil.getInstance_0().createHashtable_0(), ::StdUtil.getInstance_0().createHashtable_0());
        this.initFields_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory();
        return this;
    }
    

    function init_1(level) {
        this.init_2(::ImageCacheFactory.getInstance_0(), level);
    }
    

    function init_2(imageCache, level) {
        if (this.isInitialized_0()) {
            return;
        }
        try {
            local gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
            this.addBackgroundSpriteAnimations_1(imageCache);
            this.addTitleTextObjectAnimations_1(imageCache);
            this.addInstruction1TextObjectAnimations_1(imageCache);
            this.addInstruction2TextObjectAnimations_1(imageCache);
            this.addInstruction1bTextObjectAnimations_1(imageCache);
            ::GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_3(this.getHashtable_0(), this.getRectangleHashtable_0(), this.getRectangleArrayOfArraysHashtable_0()).init_1(::jint(-1));
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        ::BaseResourceAnimationInterfaceFactoryInterfaceFactory.init_1.call(this, level);
    }
    

    function addBackgroundSpriteAnimations_1(imageCache) {
        local BackgroundImageArray = imageCache.getHashtableP_0().get_1(this.specialAnimationResources.BACKGROUND_IMAGE_ARRAY_NAME);
        if ((BackgroundImageArray == null)) {
            throw ::Exception().jinit_Exception_1("BackgroundImageArray was null (This happens 1 time during the initial loading)");
        } else {
            this.logUtil.putF_3("BackgroundImageArray found", this, this.commonStrings.INIT);
        }
        local BackgroundAnimationInterfaceFactoryInterfaceArray = [::GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1().jinit_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1_3(2, 0, ::AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(BackgroundImageArray[0], BackgroundImageArray[0].getWidth_0(), BackgroundImageArray[0].getHeight_0(), this.angleIncrement, ::IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory_2(1, 1000), true))];
        local BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = ::jnewarray(0, null);
        this.add_2(this.specialAnimationResources.BACKGROUND_ANIMATION_NAME, ::AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(BackgroundAnimationInterfaceFactoryInterfaceArray));
        this.add_2(this.specialAnimationResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME, ::BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(BackgroundProceduralAnimationInterfaceFactoryInterfaceArray));
        local BackgroundLayerInfo = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(0, 0), 1077, 557);
        this.addRectangle_2(this.specialAnimationResources.BACKGROUND_RECTANGLE_NAME, BackgroundLayerInfo);
        local rectangleArrayOfArrays = ::jnewarray2(1, 360, null);
        local hackScale = this.scale;
        local Background1CollisionMask = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(::jd2i((::jtofloat(0.0 * hackScale))), ::jd2i((::jtofloat(0.0 * hackScale)))), ::jd2i((::jtofloat(::jtofloat((::jint(2250 - 0))) * hackScale))), ::jd2i((::jtofloat(::jtofloat((::jint(1500 - 0))) * hackScale))));
        for (local index2 = 0; (index2 &lt; 1); index2++) {
            for (local index = 0; (index &lt; 360); index++) {
                rectangleArrayOfArrays[index2][index] = Background1CollisionMask;
            }
        }
        this.addRectangleArrayOfArrays_2(this.specialAnimationResources.BACKGROUND_ANIMATION_NAME, rectangleArrayOfArrays);
    }
    

    function addTitleTextObjectAnimations_1(imageCache) {
        local TitleTextAnimationSize = ((::jint(34 * 3) / 2));
        local TitleAnimationInterfaceFactoryInterfaceArray = [::CustomTextAnimationFactory().jinit_CustomTextAnimationFactory_3("Mini Space Invaders", TitleTextAnimationSize, ::AnimationBehaviorFactory.getInstance_0())];
        local TitleProceduralAnimationInterfaceFactoryInterfaceArray = ::jnewarray(0, null);
        this.add_2(this.specialAnimationResources.TITLE_ANIMATION_NAME, ::AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(TitleAnimationInterfaceFactoryInterfaceArray));
        this.add_2(this.specialAnimationResources.TITLE_PROCEDURAL_ANIMATION_NAME, ::BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(TitleProceduralAnimationInterfaceFactoryInterfaceArray));
        local TitleLayerInfo = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(0, 0), ::jint(TitleTextAnimationSize * (::jint(12 - 1))), TitleTextAnimationSize);
        this.addRectangle_2(this.specialAnimationResources.TITLE_RECTANGLE_NAME, TitleLayerInfo);
    }
    

    function addInstruction1TextObjectAnimations_1(imageCache) {
        local Instruction1TextAnimationSize = ((::jint(20 * 3) / 2));
        local Instruction1AnimationInterfaceFactoryInterfaceArray = [::CustomTextAnimationFactory().jinit_CustomTextAnimationFactory_3("Desktop - Left, Right to move base, Ctrl or Space to Fire. ", Instruction1TextAnimationSize, ::AnimationBehaviorFactory.getInstance_0())];
        local Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray = ::jnewarray(0, null);
        this.add_2(this.specialAnimationResources.INSTRUCTION1_ANIMATION_NAME, ::AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(Instruction1AnimationInterfaceFactoryInterfaceArray));
        this.add_2(this.specialAnimationResources.INSTRUCTION1_PROCEDURAL_ANIMATION_NAME, ::BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray));
        local Instruction1LayerInfo = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(0, 0), ::jint(Instruction1TextAnimationSize * (::jint(12 - 1))), Instruction1TextAnimationSize);
        this.addRectangle_2(this.specialAnimationResources.INSTRUCTION1_RECTANGLE_NAME, Instruction1LayerInfo);
    }
    

    function addInstruction2TextObjectAnimations_1(imageCache) {
        local Instruction2TextAnimationSize = ((::jint(28 * 3) / 2));
        local Instruction2AnimationInterfaceFactoryInterfaceArray = [::CustomTextAnimationFactory().jinit_CustomTextAnimationFactory_3("Touch or press any key to start.", Instruction2TextAnimationSize, ::AnimationBehaviorFactory.getInstance_0())];
        local Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray = ::jnewarray(0, null);
        this.add_2(this.specialAnimationResources.INSTRUCTION2_ANIMATION_NAME, ::AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(Instruction2AnimationInterfaceFactoryInterfaceArray));
        this.add_2(this.specialAnimationResources.INSTRUCTION2_PROCEDURAL_ANIMATION_NAME, ::BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray));
        local Instruction2LayerInfo = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(0, 0), ::jint(Instruction2TextAnimationSize * (::jint(12 - 1))), Instruction2TextAnimationSize);
        this.addRectangle_2(this.specialAnimationResources.INSTRUCTION2_RECTANGLE_NAME, Instruction2LayerInfo);
    }
    

    function addInstruction1bTextObjectAnimations_1(imageCache) {
        local Instruction1bTextAnimationSize = ((::jint(20 * 3) / 2));
        local Instruction1bAnimationInterfaceFactoryInterfaceArray = [::CustomTextAnimationFactory().jinit_CustomTextAnimationFactory_3("Mobile - Use touch controls", Instruction1bTextAnimationSize, ::AnimationBehaviorFactory.getInstance_0())];
        local Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray = ::jnewarray(0, null);
        this.add_2(this.specialAnimationResources.INSTRUCTION1B_ANIMATION_NAME, ::AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite_1(Instruction1bAnimationInterfaceFactoryInterfaceArray));
        this.add_2(this.specialAnimationResources.INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME, ::BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite_1(Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray));
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        local Instruction1bLayerInfo = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(0, 0), ::jint(Instruction1bTextAnimationSize * (::jint(12 - 1))), Instruction1bTextAnimationSize);
        this.addRectangle_2(this.specialAnimationResources.INSTRUCTION1B_RECTANGLE_NAME, Instruction1bLayerInfo);
    }
    

    function isLoadingLevel_1(level) {
        if ((level == ::ResourceLoadingLevelFactory.getInstance_0().LOAD_GAME.getLevel_0())) {
            return true;
        } else {
            return ::BaseResourceAnimationInterfaceFactoryInterfaceFactory.isLoadingLevel_1.call(this, level);
        }
    }
    

    function isFeature_0() {
        local features = ::Features.getInstance_0();
        if (((features.isFeature_1(::GraphicsFeatureFactory.getInstance_0().IMAGE_GRAPHICS) &amp;&amp; features.isFeature_1(::GraphicsFeatureFactory.getInstance_0().IMAGE_TO_ARRAY_GRAPHICS)) &amp;&amp; !features.isDefault_1(::OpenGLFeatureFactory.getInstance_0().OPENGL))) {
            return true;
        } else {
            return false;
        }
    }
    

    function addRectangles_0() {
    }
}

::GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1 &lt;- class(::LazyImageRotationAnimationFactory) {
    static jclassname = "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";

    function initFields_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1() {
    }
        

        function jinit_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1_3(jarg0, jarg1, jarg2) {
            ::LazyImageRotationAnimationFactory.jinit_LazyImageRotationAnimationFactory_3.call(this, jarg0, jarg1, jarg2);
            this.initFields_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1();
            return this;
        }
        

        function setInitialScale_1(scaleProperties) {
            local scaleProperties1 = ::ScaleProperties().jinit_ScaleProperties_0();
            scaleProperties1.shouldScale = scaleProperties.shouldScale;
            scaleProperties1.scaleX = ::jtofloat((::jtofloat(scaleProperties.scaleX * 116.0) / (100.0).tofloat()));
            scaleProperties1.scaleY = ::jtofloat((::jtofloat(scaleProperties.scaleY * 116.0) / (100.0).tofloat()));
            scaleProperties1.scaleWidth = (::jint(scaleProperties.scaleWidth * 116) / 100);
            scaleProperties1.scaleHeight = (::jint(scaleProperties.scaleHeight * 116) / 100);
            ::LazyImageRotationAnimationFactory.setInitialScale_1.call(this, scaleProperties1);
        }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>

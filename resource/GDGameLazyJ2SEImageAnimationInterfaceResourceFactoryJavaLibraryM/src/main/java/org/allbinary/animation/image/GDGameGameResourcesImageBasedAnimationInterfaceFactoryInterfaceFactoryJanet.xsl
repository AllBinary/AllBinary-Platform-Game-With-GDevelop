<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template name="janetString">
  <xsl:param name="s"/>
  <xsl:if test="string-length($s)">
    <xsl:variable name="c" select="substring($s,1,1)"/>
    <xsl:choose>
      <xsl:when test="$c='&quot;' or $c='\'"><xsl:text>\</xsl:text><xsl:value-of select="$c"/></xsl:when>
      <xsl:when test="$c='&#10;'"><xsl:text>\n</xsl:text></xsl:when>
      <xsl:otherwise><xsl:value-of select="$c"/></xsl:otherwise>
    </xsl:choose>
    <xsl:call-template name="janetString"><xsl:with-param name="s" select="substring($s,2)"/></xsl:call-template>
  </xsl:if>
</xsl:template>

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts[position()-1 = <GD_CURRENT_INDEX>]"><xsl:variable name="index" select="count(preceding-sibling::layouts)"/><xsl:text># Generated Code Do Not Modify
# package org.allbinary.animation.image

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AnimationBehaviorFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/AnimationBehaviorFactory" "jm_getInstance" args))
(defn- AnimationInterfaceFactoryInterfaceComposite/jnew_1 [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite" "jnew_1" args))
(defn- BaseAnimationInterfaceFactoryInterfaceComposite/jnew_1 [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite" "jnew_1" args))
(defn- IndexedAnimationBehaviorFactory/jnew_2 [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/IndexedAnimationBehaviorFactory" "jnew_2" args))
(import ../../../../org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory :as BaseResourceAnimationInterfaceFactoryInterfaceFactory)
(defn- LazyImageRotationAnimationFactory/jnew_3 [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/image/LazyImageRotationAnimationFactory" "jnew_3" args))
(defn- AllBinaryJ2SEImageRotationAnimationFactory/jnew_6 [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/image/AllBinaryJ2SEImageRotationAnimationFactory" "jnew_6" args))
(defn- CustomTextAnimationFactory/jnew_3 [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/text/CustomTextAnimationFactory" "jnew_3" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources" "jm_getInstance" args))
(defn- ResourceLoadingLevelFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/resource/ResourceLoadingLevelFactory" "jm_getInstance" args))
(defn- OpenGLFeatureFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(defn- Features/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- GraphicsFeatureFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/GraphicsFeatureFactory" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- Rectangle/jnew_3 [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/Rectangle" "jnew_3" args))
(defn- GameTickDisplayInfoSingleton/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" "jm_getInstance" args))
(defn- ImageCacheFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/image/ImageCacheFactory" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- ScaleProperties/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/media/ScaleProperties" "jnew_0" args))
(defn- StdUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))
</xsl:text><xsl:choose><xsl:when test="$index=1"><xsl:text>(defn- GDConfig/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDConfig" "jm_getInstance" args))
</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text>(defn- GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jnew_3 [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "jnew_3" args))

# Java class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_init_1 nil)
(var jm_init_2 nil)
</xsl:text>
<xsl:for-each select="objects">
  <xsl:variable name="obj" select="name"/>
  <xsl:variable name="key" select="translate(name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/>
  <xsl:variable name="instance" select="../instances[name=$obj][1]"/>
  <xsl:variable name="mask" select="animations[1]/directions[1]/sprites[1][hasCustomCollisionMask='true']/customCollisionMask[1]"/>
  <xsl:variable name="method"><xsl:value-of select="name"/><xsl:choose>
    <xsl:when test="type='Sprite'">SpriteAnimations</xsl:when>
    <xsl:when test="type='TextObject::Text'">TextObjectAnimations</xsl:when>
    <xsl:otherwise><xsl:message terminate="yes">Unsupported Janet animation type</xsl:message></xsl:otherwise>
  </xsl:choose></xsl:variable>
  <xsl:text>(var jm_add</xsl:text><xsl:value-of select="$method"/><xsl:text> nil)
</xsl:text></xsl:for-each><xsl:text>(var jm_isLoadingLevel nil)
(var jm_isFeature nil)
(var jm_addRectangles nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" :jname "org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" :f_stringUtil nil :f_pointFactory nil :f_specialAnimationResources nil :f_scale 0.0 :f_halfScale 0.0 :f_scaleTouchButtons 0.0 :f_animationScale 0 :f_NaN 0 :f_angleIncrement 0 :f_sequenceArray nil} jproto))
        (JR/initReceiver this BaseResourceAnimationInterfaceFactoryInterfaceFactory/jproto BaseResourceAnimationInterfaceFactoryInterfaceFactory/jnew_4 "Game Image Animations" (JR/invoke (StdUtil/jm_getInstance) :jm_createHashtable) (JR/invoke (StdUtil/jm_getInstance) :jm_createHashtable) (JR/invoke (StdUtil/jm_getInstance) :jm_createHashtable))
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (put this :f_pointFactory (PointFactory/jm_getInstance))
    (put this :f_specialAnimationResources (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources/jm_getInstance))
    (put this :f_scale ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil/jm_getInstance) :f_scale))
    (put this :f_halfScale (/ (this :f_scale) 2))
    (put this :f_scaleTouchButtons </xsl:text><xsl:choose><xsl:when test="$index=1"><xsl:text>(JR/invoke (GDConfig/jm_getInstance) :jm_getGameScale </xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text> </xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text> </xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>)</xsl:text></xsl:when><xsl:otherwise><xsl:text>1</xsl:text></xsl:otherwise></xsl:choose><xsl:text>)
    (put this :f_animationScale 1)
    (put this :f_NaN 0)
    (put this :f_angleIncrement 1)
    (put this :f_sequenceArray @[(JR/i32 (- 1))])
    this))
    
(set jm_init_1 (fn jm_init_1 [this _level]
        (JR/invoke this :jm_init (ImageCacheFactory/jm_getInstance) _level)))
    
(set jm_init_2 (fn jm_init_2 [this _imageCache _level]
    (label jreturn
        (if (JR/invoke this :jm_isInitialized)
            (do
            (return jreturn)))
        (try
            (do
            (var _gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton/jm_getInstance))
</xsl:text>
<xsl:for-each select="objects">
  <xsl:variable name="obj" select="name"/>
  <xsl:variable name="key" select="translate(name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/>
  <xsl:variable name="instance" select="../instances[name=$obj][1]"/>
  <xsl:variable name="mask" select="animations[1]/directions[1]/sprites[1][hasCustomCollisionMask='true']/customCollisionMask[1]"/>
  <xsl:variable name="method"><xsl:value-of select="name"/><xsl:choose>
    <xsl:when test="type='Sprite'">SpriteAnimations</xsl:when>
    <xsl:when test="type='TextObject::Text'">TextObjectAnimations</xsl:when>
    <xsl:otherwise><xsl:message terminate="yes">Unsupported Janet animation type</xsl:message></xsl:otherwise>
  </xsl:choose></xsl:variable>
  <xsl:text>            (JR/invoke this :jm_add</xsl:text><xsl:value-of select="$method"/><xsl:text> _imageCache)
</xsl:text></xsl:for-each><xsl:text>            (JR/invoke (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory/jnew_3 (JR/invoke this :jm_getHashtable) (JR/invoke this :jm_getRectangleHashtable) (JR/invoke this :jm_getRectangleArrayOfArraysHashtable)) :jm_init (JR/i32 (- 1))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
        (JR/invokeFrom BaseResourceAnimationInterfaceFactoryInterfaceFactory/jproto this :jm_init _level))))
    
</xsl:text>
<xsl:for-each select="objects">
  <xsl:variable name="obj" select="name"/>
  <xsl:variable name="key" select="translate(name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/>
  <xsl:variable name="instance" select="../instances[name=$obj][1]"/>
  <xsl:variable name="mask" select="animations[1]/directions[1]/sprites[1][hasCustomCollisionMask='true']/customCollisionMask[1]"/>
  <xsl:variable name="method"><xsl:value-of select="name"/><xsl:choose>
    <xsl:when test="type='Sprite'">SpriteAnimations</xsl:when>
    <xsl:when test="type='TextObject::Text'">TextObjectAnimations</xsl:when>
    <xsl:otherwise><xsl:message terminate="yes">Unsupported Janet animation type</xsl:message></xsl:otherwise>
  </xsl:choose></xsl:variable>
  <xsl:text></xsl:text><xsl:choose><xsl:when test="type='Sprite'"><xsl:text>(set jm_add</xsl:text><xsl:value-of select="$obj"/><xsl:text>SpriteAnimations (fn jm_add</xsl:text><xsl:value-of select="$obj"/><xsl:text>SpriteAnimations [this _imageCache]
        (var _</xsl:text><xsl:value-of select="$obj"/><xsl:text>ImageArray (JR/invoke (JR/invoke _imageCache :jm_getHashtableP) :jm_get ((this :f_specialAnimationResources) :f_</xsl:text><xsl:value-of select="$key"/><xsl:text>_IMAGE_ARRAY_NAME)))
        (if (nil? _</xsl:text><xsl:value-of select="$obj"/><xsl:text>ImageArray)
            (do
            (error (JR/newException "Exception" "</xsl:text><xsl:value-of select="$obj"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)")))
            (do
            (JR/invoke (this :f_logUtil) :jm_putF "</xsl:text><xsl:value-of select="$obj"/><xsl:text>ImageArray found" this ((this :f_commonStrings) :f_INIT))))
        </xsl:text><xsl:choose><xsl:when test="$obj='Background'"><xsl:text>(var _</xsl:text><xsl:value-of select="$obj"/><xsl:text>AnimationInterfaceFactoryInterfaceArray @[(let [janonymousThis (LazyImageRotationAnimationFactory/jnew_3 </xsl:text><xsl:value-of select="$index+1"/><xsl:text> </xsl:text><xsl:value-of select="position()-1"/><xsl:text> (AllBinaryJ2SEImageRotationAnimationFactory/jnew_6 (_</xsl:text><xsl:value-of select="$obj"/><xsl:text>ImageArray 0) (JR/invoke (_</xsl:text><xsl:value-of select="$obj"/><xsl:text>ImageArray 0) :jm_getWidth) (JR/invoke (_</xsl:text><xsl:value-of select="$obj"/><xsl:text>ImageArray 0) :jm_getHeight) (this :f_angleIncrement) (IndexedAnimationBehaviorFactory/jnew_2 </xsl:text><xsl:choose><xsl:when test="animations[1]/directions[1]/looping='true'"><xsl:text>(JR/i32 (- 1))</xsl:text></xsl:when><xsl:otherwise><xsl:text>1</xsl:text></xsl:otherwise></xsl:choose><xsl:text> </xsl:text><xsl:choose><xsl:when test="animations[1]/directions[1]/timeBetweenFrames"><xsl:text></xsl:text><xsl:value-of select="round(animations[1]/directions[1]/timeBetweenFrames*1000)"/><xsl:text></xsl:text></xsl:when><xsl:otherwise><xsl:text>1000</xsl:text></xsl:otherwise></xsl:choose><xsl:text>) true))] (put janonymousThis :jm_setInitialScale_1 (fn [janonymousThis _scaleProperties]
                (var _scaleProperties1 (ScaleProperties/jnew_0))
                (set (_scaleProperties1 :f_shouldScale) (_scaleProperties :f_shouldScale))
                (set (_scaleProperties1 :f_scaleX) (JR/idiv (JR/i32 (* (_scaleProperties :f_scaleX) 116)) 100))
                (set (_scaleProperties1 :f_scaleY) (JR/idiv (JR/i32 (* (_scaleProperties :f_scaleY) 116)) 100))
                (set (_scaleProperties1 :f_scaleWidth) (JR/idiv (JR/i32 (* (_scaleProperties :f_scaleWidth) 116)) 100))
                (set (_scaleProperties1 :f_scaleHeight) (JR/idiv (JR/i32 (* (_scaleProperties :f_scaleHeight) 116)) 100))
                (JR/invokeFrom BaseResourceAnimationInterfaceFactoryInterfaceFactory/jproto this :jm_setInitialScale _scaleProperties1))) (put janonymousThis :jm_setInitialScale (get janonymousThis :jm_setInitialScale_1)) janonymousThis)])
        </xsl:text></xsl:when><xsl:otherwise><xsl:text>(var _</xsl:text><xsl:value-of select="$obj"/><xsl:text>AnimationInterfaceFactoryInterfaceArray @[(LazyImageRotationAnimationFactory/jnew_3 </xsl:text><xsl:value-of select="$index+1"/><xsl:text> </xsl:text><xsl:value-of select="position()-1"/><xsl:text> (AllBinaryJ2SEImageRotationAnimationFactory/jnew_6 (_</xsl:text><xsl:value-of select="$obj"/><xsl:text>ImageArray 0) (JR/invoke (_</xsl:text><xsl:value-of select="$obj"/><xsl:text>ImageArray 0) :jm_getWidth) (JR/invoke (_</xsl:text><xsl:value-of select="$obj"/><xsl:text>ImageArray 0) :jm_getHeight) (this :f_angleIncrement) (IndexedAnimationBehaviorFactory/jnew_2 </xsl:text><xsl:choose><xsl:when test="animations[1]/directions[1]/looping='true'"><xsl:text>(JR/i32 (- 1))</xsl:text></xsl:when><xsl:otherwise><xsl:text>1</xsl:text></xsl:otherwise></xsl:choose><xsl:text> </xsl:text><xsl:choose><xsl:when test="animations[1]/directions[1]/timeBetweenFrames"><xsl:text></xsl:text><xsl:value-of select="round(animations[1]/directions[1]/timeBetweenFrames*1000)"/><xsl:text></xsl:text></xsl:when><xsl:otherwise><xsl:text>1000</xsl:text></xsl:otherwise></xsl:choose><xsl:text>) true))])
        </xsl:text></xsl:otherwise></xsl:choose><xsl:text>(var _</xsl:text><xsl:value-of select="$obj"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray (array/new-filled 0 nil))
        (JR/invoke this :jm_add ((this :f_specialAnimationResources) :f_</xsl:text><xsl:value-of select="$key"/><xsl:text>_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite/jnew_1 _</xsl:text><xsl:value-of select="$obj"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        (JR/invoke this :jm_add ((this :f_specialAnimationResources) :f_</xsl:text><xsl:value-of select="$key"/><xsl:text>_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite/jnew_1 _</xsl:text><xsl:value-of select="$obj"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        (var _</xsl:text><xsl:value-of select="$obj"/><xsl:text>LayerInfo (Rectangle/jnew_3 (JR/invoke (this :f_pointFactory) :jm_createXY 0 0) </xsl:text><xsl:choose><xsl:when test="$instance/width != 0 and $instance/height != 0"><xsl:text></xsl:text><xsl:value-of select="$instance/width"/><xsl:text> </xsl:text><xsl:value-of select="$instance/height"/><xsl:text></xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text><xsl:choose><xsl:when test="$instance"><xsl:text>(JR/invoke (_</xsl:text><xsl:value-of select="$obj"/><xsl:text>ImageArray 0) :jm_getWidth)</xsl:text></xsl:when><xsl:otherwise><xsl:text>(JR/invoke (_</xsl:text><xsl:value-of select="$obj"/><xsl:text>ImageArray 0) :jm_getHeight)</xsl:text></xsl:otherwise></xsl:choose><xsl:text> (JR/invoke (_</xsl:text><xsl:value-of select="$obj"/><xsl:text>ImageArray 0) :jm_getHeight)</xsl:text></xsl:otherwise></xsl:choose><xsl:text>))
        (JR/invoke this :jm_addRectangle ((this :f_specialAnimationResources) :f_</xsl:text><xsl:value-of select="$key"/><xsl:text>_RECTANGLE_NAME) _</xsl:text><xsl:value-of select="$obj"/><xsl:text>LayerInfo)</xsl:text><xsl:choose><xsl:when test="not(string(animations[1]/name))"><xsl:text></xsl:text><xsl:choose><xsl:when test="$mask"><xsl:text>
        (var _rectangleArrayOfArrays (seq [jindex1 :range [0 1]] (array/new-filled 360 nil)))
        (var _hackScale (this :f_scale))
        (var _</xsl:text><xsl:value-of select="$obj"/><xsl:text>1CollisionMask (Rectangle/jnew_3 (JR/invoke (this :f_pointFactory) :jm_createXY (JR/d2i (* </xsl:text><xsl:value-of select="$mask/array[1]/x"/><xsl:text> _hackScale)) (JR/d2i (* </xsl:text><xsl:value-of select="$mask/array[1]/y"/><xsl:text> _hackScale))) (JR/d2i (* (JR/i32 (- </xsl:text><xsl:value-of select="$mask/array[3]/x"/><xsl:text> </xsl:text><xsl:value-of select="$mask/array[1]/x"/><xsl:text>)) _hackScale)) (JR/d2i (* (JR/i32 (- </xsl:text><xsl:value-of select="$mask/array[4]/y"/><xsl:text> </xsl:text><xsl:value-of select="$mask/array[1]/y"/><xsl:text>)) _hackScale))))
        (do
            (var _index2 0)
            (while (&lt; _index2 1)
                (do
            (do
                (var _index 0)
                (while (&lt; _index 360)
                    (do
                (set ((_rectangleArrayOfArrays _index2) _index) _</xsl:text><xsl:value-of select="$obj"/><xsl:text>1CollisionMask))
                    (do (set _index (JR/i32 (+ _index 1)))))))
                (do (set _index2 (JR/i32 (+ _index2 1))))))
        (JR/invoke this :jm_addRectangleArrayOfArrays ((this :f_specialAnimationResources) :f_</xsl:text><xsl:value-of select="$key"/><xsl:text>_ANIMATION_NAME) _rectangleArrayOfArrays)</xsl:text></xsl:when><xsl:otherwise><xsl:text>
        (var _rectangleArrayOfArrays (seq [jindex1 :range [0 1]] (array/new-filled 360 nil)))
        (var _autoScale 1.0)
        (var _newX (JR/idiv (JR/i32 (- (* (JR/invoke _</xsl:text><xsl:value-of select="$obj"/><xsl:text>LayerInfo :jm_getWidth) 1.44) (JR/invoke _</xsl:text><xsl:value-of select="$obj"/><xsl:text>LayerInfo :jm_getWidth))) 2))
        (var _newY (JR/idiv (JR/i32 (- (* (JR/invoke _</xsl:text><xsl:value-of select="$obj"/><xsl:text>LayerInfo :jm_getHeight) 1.44) (JR/invoke _</xsl:text><xsl:value-of select="$obj"/><xsl:text>LayerInfo :jm_getHeight))) 2))
        (var _</xsl:text><xsl:value-of select="$obj"/><xsl:text>RotationCollisionMask (Rectangle/jnew_3 (JR/invoke (this :f_pointFactory) :jm_createXY (JR/d2i (* (* _newX 3) _autoScale)) (JR/d2i (* (* _newY 3) _autoScale))) (* (JR/i32 (* (JR/invoke _</xsl:text><xsl:value-of select="$obj"/><xsl:text>LayerInfo :jm_getWidth) 3)) _autoScale) (* (JR/i32 (* (JR/invoke _</xsl:text><xsl:value-of select="$obj"/><xsl:text>LayerInfo :jm_getHeight) 3)) _autoScale)))
        (do
            (var _index2 0)
            (while (&lt; _index2 1)
                (do
            (do
                (var _index 0)
                (while (&lt; _index 360)
                    (do
                (set ((_rectangleArrayOfArrays _index2) _index) _</xsl:text><xsl:value-of select="$obj"/><xsl:text>RotationCollisionMask))
                    (do (set _index (JR/i32 (+ _index 1)))))))
                (do (set _index2 (JR/i32 (+ _index2 1))))))
        (JR/invoke this :jm_addRectangleArrayOfArrays ((this :f_specialAnimationResources) :f_</xsl:text><xsl:value-of select="$key"/><xsl:text>_ANIMATION_NAME) _rectangleArrayOfArrays)</xsl:text></xsl:otherwise></xsl:choose><xsl:text></xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text>))
    
</xsl:text></xsl:when><xsl:otherwise><xsl:text>(set jm_add</xsl:text><xsl:value-of select="$obj"/><xsl:text>TextObjectAnimations (fn jm_add</xsl:text><xsl:value-of select="$obj"/><xsl:text>TextObjectAnimations [this _imageCache]
        (var _</xsl:text><xsl:value-of select="$obj"/><xsl:text>TextAnimationSize (JR/idiv (JR/i32 (* </xsl:text><xsl:value-of select="characterSize"/><xsl:text> 3)) 2))
        (var _</xsl:text><xsl:value-of select="$obj"/><xsl:text>AnimationInterfaceFactoryInterfaceArray @[(CustomTextAnimationFactory/jnew_3 "</xsl:text><xsl:call-template name="janetString"><xsl:with-param name="s" select="string"/></xsl:call-template><xsl:text>" _</xsl:text><xsl:value-of select="$obj"/><xsl:text>TextAnimationSize (AnimationBehaviorFactory/jm_getInstance))])
        (var _</xsl:text><xsl:value-of select="$obj"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray (array/new-filled 0 nil))
        (JR/invoke this :jm_add ((this :f_specialAnimationResources) :f_</xsl:text><xsl:value-of select="$key"/><xsl:text>_ANIMATION_NAME) (AnimationInterfaceFactoryInterfaceComposite/jnew_1 _</xsl:text><xsl:value-of select="$obj"/><xsl:text>AnimationInterfaceFactoryInterfaceArray))
        (JR/invoke this :jm_add ((this :f_specialAnimationResources) :f_</xsl:text><xsl:value-of select="$key"/><xsl:text>_PROCEDURAL_ANIMATION_NAME) (BaseAnimationInterfaceFactoryInterfaceComposite/jnew_1 _</xsl:text><xsl:value-of select="$obj"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray))
        (var _</xsl:text><xsl:value-of select="$obj"/><xsl:text>LayerInfo (Rectangle/jnew_3 (JR/invoke (this :f_pointFactory) :jm_createXY 0 0) (JR/i32 (* _</xsl:text><xsl:value-of select="$obj"/><xsl:text>TextAnimationSize (JR/i32 (- 12 1)))) _</xsl:text><xsl:value-of select="$obj"/><xsl:text>TextAnimationSize))
        (JR/invoke this :jm_addRectangle ((this :f_specialAnimationResources) :f_</xsl:text><xsl:value-of select="$key"/><xsl:text>_RECTANGLE_NAME) _</xsl:text><xsl:value-of select="$obj"/><xsl:text>LayerInfo)))
    
</xsl:text></xsl:otherwise></xsl:choose><xsl:text></xsl:text></xsl:for-each><xsl:text>(set jm_isLoadingLevel (fn jm_isLoadingLevel [this _level]
        (if (= _level (JR/invoke ((ResourceLoadingLevelFactory/jm_getInstance) :f_LOAD_GAME) :jm_getLevel))
            (do
            (break true))
            (do
            (break (JR/invokeFrom BaseResourceAnimationInterfaceFactoryInterfaceFactory/jproto this :jm_isLoadingLevel _level))))))
    
(set jm_isFeature (fn jm_isFeature [this]
        (var _features (Features/jm_getInstance))
        (if (and (and (JR/invoke _features :jm_isFeature ((GraphicsFeatureFactory/jm_getInstance) :f_IMAGE_GRAPHICS)) (JR/invoke _features :jm_isFeature ((GraphicsFeatureFactory/jm_getInstance) :f_IMAGE_TO_ARRAY_GRAPHICS))) (not (JR/invoke _features :jm_isDefault ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL))))
            (do
            (break true))
            (do
            (break false)))))
    
(set jm_addRectangles (fn jm_addRectangles [this]
    nil))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" :java-interfaces [] :jm_init_1 jm_init_1 :jm_init_2 jm_init_2 :types_jm_init_2 ["Any" "ImageCache" "INT" ] </xsl:text>
<xsl:for-each select="objects">
  <xsl:variable name="obj" select="name"/>
  <xsl:variable name="key" select="translate(name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/>
  <xsl:variable name="instance" select="../instances[name=$obj][1]"/>
  <xsl:variable name="mask" select="animations[1]/directions[1]/sprites[1][hasCustomCollisionMask='true']/customCollisionMask[1]"/>
  <xsl:variable name="method"><xsl:value-of select="name"/><xsl:choose>
    <xsl:when test="type='Sprite'">SpriteAnimations</xsl:when>
    <xsl:when test="type='TextObject::Text'">TextObjectAnimations</xsl:when>
    <xsl:otherwise><xsl:message terminate="yes">Unsupported Janet animation type</xsl:message></xsl:otherwise>
  </xsl:choose></xsl:variable>
  <xsl:text> :jm_add</xsl:text><xsl:value-of select="$method"/><xsl:text> jm_add</xsl:text><xsl:value-of select="$method"/><xsl:text> :types_jm_add</xsl:text><xsl:value-of select="$method"/><xsl:text>_1 ["Any" "ImageCache" ]  :jm_add</xsl:text><xsl:value-of select="$method"/><xsl:text>_1 jm_add</xsl:text><xsl:value-of select="$method"/><xsl:text></xsl:text></xsl:for-each><xsl:text> :jm_isLoadingLevel jm_isLoadingLevel :jm_isLoadingLevel_1 jm_isLoadingLevel :jm_isFeature jm_isFeature :jm_isFeature_0 jm_isFeature :jm_addRectangles jm_addRectangles :jm_addRectangles_0 jm_addRectangles} BaseResourceAnimationInterfaceFactoryInterfaceFactory/jproto))


</xsl:text></xsl:for-each>
</xsl:template>
</xsl:stylesheet>

<?xml version="1.0" encoding="UTF-8" ?>

<!--
AllBinary Open License Version 1
Copyright (c) 2011 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->

<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/replace.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/reverse.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/split.xsl" />
    
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDScaling.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDGlobalCalls.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDNodeId.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDExternalEvents.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDObjectClassProperty.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDObjectClassPropertyGDObjects.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDObjectAssign.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDActionCentreCameraGlobal.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDActionZoomCameraGlobal.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDObjectResources.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDObjectAtIndex.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventClassPropertyActions.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventClassPropertyConditions.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventCreateAssignGDObject.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDEventWithOnceCondition.xsl" />

    <xsl:output method="html" indent="yes" />

    <xsl:template match="/game">

        <xsl:for-each select="layouts" >
            <xsl:variable name="layoutIndex" select="position() - 1" />

            <xsl:if test="number($layoutIndex) =
                <GD_CURRENT_INDEX>" >
                <!-- Android images assets need to be enlarged if they are not setup to be inside the cirle area needed -->
                <xsl:variable name="enlargeTheImageBackgroundForRotation" >true</xsl:variable>
                <xsl:variable name="layoutName" select="name" />
                <xsl:variable name="objectsGroupsAsString" >,<xsl:for-each select="objectsGroups" ><xsl:value-of select="name" />,</xsl:for-each></xsl:variable>
                <xsl:variable name="instancesAsString" >,<xsl:for-each select="instances" ><xsl:value-of select="layer" />:<xsl:value-of select="name" />,</xsl:for-each></xsl:variable>
                <xsl:variable name="objectsAsString" >,<xsl:for-each select="/game/objects" ><xsl:value-of select="type" />:<xsl:value-of select="name" />,</xsl:for-each>,<xsl:for-each select="objects" ><xsl:value-of select="type" />:<xsl:value-of select="name" />,</xsl:for-each></xsl:variable>
                <xsl:variable name="createdObjectsAsString" >,<xsl:call-template name="externalEventsCreateActions" ><xsl:with-param name="totalRecursions" ><xsl:value-of select="0" /></xsl:with-param><xsl:with-param name="layoutName" ><xsl:value-of select="$layoutName" /></xsl:with-param></xsl:call-template><xsl:call-template name="createActions" ><xsl:with-param name="totalRecursions" ><xsl:value-of select="0" /></xsl:with-param></xsl:call-template></xsl:variable>
                <xsl:variable name="externalEventActionModVarSceneAsString" >,<xsl:call-template name="externalEventActionModVarScene" ><xsl:with-param name="totalRecursions" ><xsl:value-of select="0" /></xsl:with-param><xsl:with-param name="layoutName" ><xsl:value-of select="$layoutName" /></xsl:with-param></xsl:call-template><xsl:call-template name="externalEventActionModVarScene" ><xsl:with-param name="totalRecursions" ><xsl:value-of select="0" /></xsl:with-param></xsl:call-template></xsl:variable>
                //objectsGroupsAsString=<xsl:value-of select="$objectsGroupsAsString" />
                //instancesAsString=<xsl:value-of select="$instancesAsString" />
                //createdObjectsAsString=<xsl:value-of select="$createdObjectsAsString" />
                //objectsAsString=<xsl:value-of select="$objectsAsString" />
                //externalEventActionModVarSceneAsString=<xsl:value-of select="$externalEventActionModVarSceneAsString" />
                
                package org.allbinary.game.canvas;

                import org.allbinary.AndroidUtil;
                import org.allbinary.J2MEUtil;
                import org.allbinary.game.layout.GDConfig;
                import org.allbinary.animation.AnimationBehavior;
                import org.allbinary.animation.AnimationInterfaceFactoryInterface;
                import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite;
                import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite;
                import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface;
                import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface;
                import org.allbinary.animation.RotationAnimationFactory;
                import org.allbinary.animation.image.GD<xsl:value-of select="$layoutIndex" />GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
                import org.allbinary.animation.special.SpecialAnimation;
                import org.allbinary.animation.compound.SliderAnimationInterfaceFactory;
                import org.allbinary.animation.NullAnimationFactory;
                import org.allbinary.animation.NullRotationAnimationFactory;
                import org.allbinary.animation.text.CustomTextAnimationFactory;
                import org.allbinary.game.layer.GDGameLayerFactory;
                import org.allbinary.game.layer.GDCustomGameLayerFactory;
                import org.allbinary.game.identification.Group;
                import org.allbinary.game.layer.AllBinaryGameLayerManager;
                import org.allbinary.game.layer.GDSingleAnimationBehaviorFactory;
                import org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory;
                import org.allbinary.game.layer.GDAnimationBehaviorBase;
                import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory;
                import org.allbinary.game.layer.GDPrimitiveDrawing;
                import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
                import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
                import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory;
                import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory;
                import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory;
                import org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory;
                import org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory;
                import org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory;
                import org.allbinary.game.layer.special.GDConditionWithGroupActions;
                import org.allbinary.game.layout.GDObject;
                import org.allbinary.graphics.GPoint;
                import org.allbinary.graphics.PointFactory;
                import org.allbinary.graphics.Rectangle;
                import org.allbinary.graphics.color.BasicColor;
                import org.allbinary.graphics.color.BasicColorUtil;
                import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
                import org.allbinary.string.CommonStrings;
                import org.allbinary.string.CommonSeps;
                import org.allbinary.logic.string.StringUtil;
                import org.allbinary.logic.communication.log.LogUtil;
                import org.allbinary.util.BasicArrayList;
                import org.allbinary.util.BasicArrayListD;
                import org.allbinary.media.ScaleProperties;
                import org.allbinary.game.layer.GDRotationBehaviorFactory;
                import org.allbinary.game.configuration.feature.Features;
                import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
                import org.allbinary.game.layer.NullGDGameLayerFactory;
                import org.allbinary.logic.NullUtil;

                //LayoutGDResources name=<xsl:value-of select="$layoutName" />
                public class GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGDResources extends SpecialAnimation
                {

                    private static Object instance = NullUtil.getInstance().NULL_OBJECT;
                        
                        public static GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGDResources getInstanceOrCreate() throws Exception {
                            if(GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGDResources.instance == NullUtil.getInstance().NULL_OBJECT) {
                                GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGDResources.instance = new GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGDResources();
                            }
                            return (GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGDResources) GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGDResources.instance;
                        }
                        
                        public static GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGDResources getInstance()
                        {
                            return (GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGDResources) GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGDResources.instance;
                        }

                        private final PointFactory pointFactory = PointFactory.getInstance();

                        private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();
                        private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

                        private final GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals globals = GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGlobals.getInstance();
       
                        private final GD<xsl:value-of select="$layoutIndex" />SpecialAnimationResources specialAnimationResources = GD<xsl:value-of select="$layoutIndex" />SpecialAnimationResources.getInstance();
                        private final GD<xsl:value-of select="$layoutIndex" />GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory animationInterfaceFactoryInterfaceFactory = new GD<xsl:value-of select="$layoutIndex" />GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory();

                    //objectsGroups - START
                    <xsl:for-each select="objectsGroups" >
                        public final BasicArrayList <xsl:value-of select="name" />GDGameLayerFactoryList = new BasicArrayListD();
                        <xsl:for-each select="objects" >
                        </xsl:for-each>
                    </xsl:for-each>
                    //objectsGroups - END
                        
                    <xsl:call-template name="objectsProperties" >
                        <xsl:with-param name="enlargeTheImageBackgroundForRotation" >
                            <xsl:value-of select="$enlargeTheImageBackgroundForRotation" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            <xsl:value-of select="$layoutIndex" />
                        </xsl:with-param>
                        <xsl:with-param name="instancesAsString" >
                            <xsl:value-of select="$instancesAsString" />
                        </xsl:with-param>
                    </xsl:call-template>
                        
                        //objects - all - //resource properties
                    <xsl:for-each select="objects" >
                        
                        //Object name = <xsl:value-of select="name" /> as <xsl:value-of select="type" /> - //With tags <xsl:for-each select="tags" >?</xsl:for-each> - //With variables <xsl:for-each select="variables" >?</xsl:for-each> - //With effects <xsl:for-each select="effects" >?</xsl:for-each>
                        public GDGameLayerFactory <xsl:value-of select="name" />GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
                    </xsl:for-each>

                    private GD<xsl:value-of select="$layoutIndex" />SpecialAnimationGDResources() throws Exception {

                        super(AnimationBehavior.getInstance());

                        //try {
                        
                            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            
                    final float scale = GDConfig.getInstance().<xsl:if test="/game/properties/freeType" >getTextScale</xsl:if><xsl:if test="not(/game/properties/freeType)" >getScaleThreed</xsl:if>(GD<xsl:value-of select="$layoutIndex" />LayoutUtil.getInstance().scale);

                    final Features features = Features.getInstance();
                    final OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
                    final boolean isThreed = features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D)
                            || features.isFeature(openGLFeatureFactory.OPENGL_3D);

                    this.animationInterfaceFactoryInterfaceFactory.init(<xsl:value-of select="$layoutIndex" />);
                                        
                    <xsl:call-template name="objectsAssign" >
                        <xsl:with-param name="enlargeTheImageBackgroundForRotation" >
                            <xsl:value-of select="$enlargeTheImageBackgroundForRotation" />
                        </xsl:with-param>
                        <xsl:with-param name="layoutIndex" >
                            <xsl:value-of select="$layoutIndex" />
                        </xsl:with-param>
                        <xsl:with-param name="instancesAsString" >
                            <xsl:value-of select="$instancesAsString" />
                        </xsl:with-param>
                    </xsl:call-template>
                    <xsl:text>&#10;</xsl:text>                    
                    
                    //objectsGroups - START
                    <xsl:for-each select="objectsGroups" >
                        <xsl:variable name="name" ><xsl:value-of select="name" /></xsl:variable>
                        <xsl:for-each select="objects" >
                            this.<xsl:value-of select="$name" />GDGameLayerFactoryList.add(<xsl:choose><xsl:when test="name = /game/objects/name">GDGlobalsGDResources.getInstance()</xsl:when><xsl:otherwise>this</xsl:otherwise></xsl:choose>.<xsl:value-of select="name" />GDGameLayerFactory);
                        </xsl:for-each>
                    </xsl:for-each>
                    //objectsGroups - END

                    <xsl:if test="$layoutIndex = 1" >
                    //GameAreaBoxUtil.getInstance().addGameLayerFactories(animationInterfaceFactoryInterfaceFactory);
                    </xsl:if>

                    this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);

                        //} catch(Exception e) {
                            //this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
                        //}

                    }

                }
            </xsl:if>
        </xsl:for-each>
    </xsl:template>

    <xsl:key name="objectsByName" match="objects" use="name" />

    <xsl:key name="objectsGroupsByName" match="objectsGroups" use="name" />

</xsl:stylesheet>

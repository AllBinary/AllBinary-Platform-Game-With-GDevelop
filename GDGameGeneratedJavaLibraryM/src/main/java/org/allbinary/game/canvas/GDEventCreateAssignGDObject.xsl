<?xml version="1.0" encoding="windows-1252"?>

<!--
AllBinary Open License Version 1
Copyright (c) 2011 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->

<xsl:stylesheet version="1.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >

    <xsl:import href="./GDNodeId.xsl" />
    <xsl:import href="./GDEventLogicConstruction.xsl" />
    <xsl:import href="./condition/GDConditionUtils.xsl" />
            
    <!-- One image per animation uses the full bitmap. Do not use a sprite strip's entire width. -->
    <xsl:template name="createdSpriteWidth">
        <xsl:param name="name"/>
        <xsl:choose>
            <xsl:when test="ancestor::layouts[1]/objects[name=$name and animations and not(animations[count(directions/sprites)!=1])]">Width</xsl:when>
            <xsl:otherwise>Height</xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="createGDObject" >
        <xsl:param name="layoutIndex" />
        <xsl:param name="objectsAsString" />
        <xsl:param name="objectsGroupsAsString" />
        <xsl:param name="nodeAsString" />
        <xsl:param name="caller" />
        <xsl:param name="gameLayer" />

        <xsl:variable name="quote" >"</xsl:variable>
                    <xsl:variable name="name" ><xsl:for-each select="parameters" ><xsl:if test="position() = 2" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>

                    <xsl:variable name="spriteName" >,Sprite:<xsl:value-of select="$name" />,</xsl:variable>
                    <xsl:variable name="textInputName" >,TextInput::TextInputObject:<xsl:value-of select="$name" />,</xsl:variable>

                    //createGDObject - <xsl:value-of select="$name" /> - parameters=<xsl:for-each select="parameters" ><xsl:value-of select="position()" /><xsl:value-of select="translate(text(), '&#10;', '')" />,</xsl:for-each>

                    <xsl:variable name="paramTwoAsObject" >
                        <xsl:for-each select="parameters" >
                            <xsl:if test="position() = 3" >
                                <xsl:if test="contains(text(), '.')" >
                                    <xsl:variable name="name2" ><xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="substring-before(text(), '.')" /></xsl:with-param><xsl:with-param name="find" >(</xsl:with-param><xsl:with-param name="replacementText" ></xsl:with-param></xsl:call-template></xsl:variable>
                                    <xsl:if test="$name != $name2" >
                                        <xsl:variable name="objectNameWithSeps" >:<xsl:value-of select="$name2" />,</xsl:variable>
                                        <xsl:variable name="hasObjectGroup" >
                                            <xsl:for-each select="//objectsGroups" >
                                                <xsl:if test="name = $name2" >
                                                    <xsl:value-of select="$name2" />
                                                </xsl:if>
                                            </xsl:for-each>
                                        </xsl:variable>
                                        <xsl:if test="contains($objectsAsString, $objectNameWithSeps) or string-length($hasObjectGroup) > 0" >
                                            <xsl:value-of select="$name2" />
                                        </xsl:if>
                                    </xsl:if>
                                </xsl:if>
                            </xsl:if>
                        </xsl:for-each>
                    </xsl:variable>
                    <xsl:variable name="paramThreeAsObject" >
                        <xsl:for-each select="parameters" >
                            <xsl:if test="position() = 4" >
                                <xsl:if test="contains(text(), '.')" >
                                    <xsl:variable name="name2" ><xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="substring-before(text(), '.')" /></xsl:with-param><xsl:with-param name="find" >(</xsl:with-param><xsl:with-param name="replacementText" ></xsl:with-param></xsl:call-template></xsl:variable>
                                    <xsl:if test="$name != $name2" >
                                        <xsl:variable name="objectNameWithSeps" >:<xsl:value-of select="$name2" />,</xsl:variable>
                                        <xsl:variable name="hasObjectGroup" >
                                            <xsl:for-each select="//objectsGroups" >
                                                <xsl:if test="name = $name2" >
                                                    <xsl:value-of select="$name2" />
                                                </xsl:if>
                                            </xsl:for-each>
                                        </xsl:variable>
                                        <xsl:if test="contains($objectsAsString, $objectNameWithSeps) or string-length($hasObjectGroup) > 0" >
                                            <xsl:variable name="nodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
                                            <!-- is already defined -->
                                            <xsl:for-each select="../parameters" >
                                                <xsl:if test="position() = 3" >
                                                    <xsl:if test="contains(text(), '.')" >
                                                        <xsl:variable name="nodeId2" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
                                                        <xsl:variable name="name3" ><xsl:value-of select="substring-before(text(), '.')" /></xsl:variable>
                                                        <xsl:if test="$name2 != $name3" >
                                                            <xsl:value-of select="$name2" />
                                                        </xsl:if>
                                                    </xsl:if>
                                                </xsl:if>
                                            </xsl:for-each>
                                        </xsl:if>
                                    </xsl:if>
                                </xsl:if>
                            </xsl:if>
                        </xsl:for-each>
                    </xsl:variable>
                    
<!--
                    <xsl:if test="contains($objectsAsString, $spriteName) or contains($objectsAsString, $textInputName)" >
                    this.logUtil.put(
                    "Sprite info: <xsl:value-of select="$name" /> l: " + ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />ImageArray.length)) +
                    "w: " + ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Width(0))) +
                    "h: " + ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height(0)))
                    , this, this.commonStrings.PROCESS);
                    </xsl:if>
-->

                    <xsl:variable name="gdObjectFactory" >GD<xsl:call-template name="objectFactory" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param></xsl:call-template>GDObjectsFactory.<xsl:value-of select="$name" /></xsl:variable>

                    //createGDObject - //GDEventCreatedAssignGDObject
                    final <xsl:value-of select="$gdObjectFactory" /><xsl:text> </xsl:text><xsl:value-of select="$name" /> = (<xsl:value-of select="$gdObjectFactory" />) <xsl:call-template name="objectFactoryFromProperty" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />GDObjectFactory.get(
                    //Objects have name - <xsl:value-of select="$name" />/<xsl:value-of select="$spriteName" />
                            <xsl:if test="contains($objectsAsString, $spriteName)" >
                                //(int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Width(0) / 1.44f),
                                //(int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height(0) / 1.44f),
<!--                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Width(0))) ==
                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height(0))) ? 
                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height(0))) :
                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height(0)) * scale)
-->
                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" /><xsl:call-template name="createdSpriteWidth"><xsl:with-param name="name" select="$name"/></xsl:call-template>(0)))
                                ,
<!--                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Width(0))) ==
                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height(0))) ? 
                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height(0))) :
                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height(0)) * scale)
-->
                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height(0)))
                                ,
                            </xsl:if>
                            <xsl:variable name="name2" >:<xsl:value-of select="$name" />,</xsl:variable>
                            <xsl:if test="contains($objectsGroupsAsString, $name2)" >
                                
                                <xsl:text>&#10;</xsl:text>
                                <xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.get<xsl:value-of select="$name" />Width(createIndex),
                                <xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.get<xsl:value-of select="$name" />Height(createIndex),

                            </xsl:if>
                            <xsl:if test="not(contains($objectsAsString, $spriteName) or contains($objectsGroupsAsString, $name2))" >
                                //<xsl:value-of select="$caller" /> - //createGDObject - Object was not a Sprite or params where null
<!--                                //- <xsl:value-of select="$objectsAsString" /> - <xsl:value-of select="$objectsGroupsAsString" />-->
                                0, 0,
                            </xsl:if>
                    //parameters2
                    <xsl:for-each select="parameters" >
                        <xsl:if test="position() = 2" >
                            <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="text()" /></xsl:with-param></xsl:call-template>.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="text()" /></xsl:with-param></xsl:call-template>_OBJECT_NAME
                        </xsl:if>
                    </xsl:for-each>);

                    <xsl:value-of select="$name" />.set(
                    //parameters
                    <xsl:for-each select="parameters" >
                        <xsl:if test="position() != 2" >
                            //position=<xsl:value-of select="position()" /><xsl:text>&#10;</xsl:text>
                            <xsl:if test="position() != last()" >
                                <xsl:variable name="param" >
                                <xsl:if test="string-length(text()) = 0" >
                                    this.stringUtil.EMPTY_STRING
                                </xsl:if>
                                <xsl:if test="string-length(text()) > 0" >
                                    <xsl:call-template name="string-replace-all" >
                                        <xsl:with-param name="text" >
                                    <xsl:call-template name="string-replace-all" >
                                        <xsl:with-param name="text" >
                                            <xsl:value-of select="text()" />
                                        </xsl:with-param>                                
                                        <xsl:with-param name="find" >&quot;&quot;</xsl:with-param>
                                        <xsl:with-param name="replacementText" >stringUtil.EMPTY_STRING</xsl:with-param>
                                    </xsl:call-template>
                                        </xsl:with-param>
                                        <xsl:with-param name="find" ><xsl:value-of select="$quote" /></xsl:with-param>
                                        <xsl:with-param name="replacementText" ></xsl:with-param>
                                    </xsl:call-template>
                                </xsl:if>
                                </xsl:variable>                                
                                <xsl:if test="not(contains($param, 'SceneInstancesCount('))" >
                                    <xsl:choose>
                                        <xsl:when test="position()=1 and ../type/value='Create'">this.stringUtil.EMPTY_STRING</xsl:when>
                                        <xsl:when test="(position()=3 or position()=4) and (not(contains(., '&quot;')) or contains(., '.PointX(') or contains(., '.PointY(') or contains(.,'::this.gdUtil.'))">
                                            <xsl:call-template name="createCoordinate"><xsl:with-param name="expression" select="string($param)"/></xsl:call-template>
                                        </xsl:when>
                                        <xsl:otherwise><xsl:value-of select="$param"/></xsl:otherwise>
                                    </xsl:choose>,
                                </xsl:if>
                                <xsl:if test="contains($param, 'SceneInstancesCount(')" >
                                    <xsl:variable name="objectName" >
                                        <xsl:value-of select="substring-before(substring-after($param, 'SceneInstancesCount('), ')')" />
                                    </xsl:variable>
                                    <xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="text()" /></xsl:with-param><xsl:with-param name="find" ><xsl:value-of select="$objectName" /></xsl:with-param><xsl:with-param name="replacementText" ><xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="$objectName" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$objectName" />GDGameLayerList.size()</xsl:with-param></xsl:call-template>,
                                </xsl:if>
                            </xsl:if>
                        </xsl:if>
                    </xsl:for-each>
                    //createGDObject - //zOrder - <xsl:value-of select="zOrder" />
                    <xsl:for-each select="parameters" >
                        <xsl:if test="position() = last()" >
                            //last=<xsl:value-of select="text()" /> (Base Layer is emtpy)
                            <xsl:variable name="doubleQuote" >""</xsl:variable>
                            <xsl:choose>
                                <xsl:when test="contains(., 'Below')">5</xsl:when>
                                <xsl:when test="contains(., 'Above')">7</xsl:when>
                                <xsl:when test="contains(., 'Overlay') or contains(., 'gui') or contains(., 'UI')">Integer.MAX_VALUE - 1</xsl:when>
                                <xsl:when test="contains(., 'Top')">Integer.MAX_VALUE</xsl:when>
                                <xsl:otherwise><xsl:call-template name="createdBaseDepth"/></xsl:otherwise>
                            </xsl:choose>
                        </xsl:if>
                    </xsl:for-each>);
                    <xsl:value-of select="$name"/>.gdLayerName = "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="translate(parameters[last()], '&quot;&#13;&#10;', '')"/></xsl:call-template>";
                    <xsl:value-of select="$name"/>.placementDepthBase = this.globals.instructions.layerDepthOffset(<xsl:value-of select="$name"/>.gdLayerName);
                    
                    <xsl:if test="not(contains($objectsAsString, $spriteName) or contains($objectsGroupsAsString, $name))" >
                        //this.logUtil.putF("GDObject:<xsl:value-of select="$name" /> != <xsl:value-of select="$spriteName" />", this, this.commonStrings.PROCESS);
                    </xsl:if>

    </xsl:template>

    <xsl:template name="createByNameGDObject" >
        <xsl:param name="layoutIndex" />
        <xsl:param name="objectsAsString" />
        <xsl:param name="objectsGroupsAsString" />
        <xsl:param name="nodeAsString" />
        <xsl:param name="shouldSkipParams" />

        <xsl:variable name="quote" >"</xsl:variable>
                    <xsl:variable name="name" ><xsl:for-each select="parameters" ><xsl:if test="position() = 2" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                    <xsl:variable name="spriteName" >,Sprite:<xsl:value-of select="$name" />,</xsl:variable>
                    <xsl:variable name="textInputName" >,TextInput::TextInputObject:<xsl:value-of select="$name" />,</xsl:variable>

                    //createByNameGDObject - <xsl:value-of select="$name" />

                    <xsl:variable name="gameLayerName3" ><xsl:for-each select="parameters" ><xsl:if test="position() = 4" ><xsl:value-of select="substring-before(text(), '.')" /></xsl:if></xsl:for-each></xsl:variable>
                    //gameLayerName3=<xsl:value-of select="$gameLayerName3" />
                    <xsl:variable name="gameLayerName4" ><xsl:for-each select="parameters" ><xsl:if test="position() = 4 and contains(text(), '-')" ><xsl:value-of select="substring-after($gameLayerName3, '-')" /></xsl:if><xsl:if test="position() = 4 and not(contains($gameLayerName3, '-'))" ><xsl:value-of select="$gameLayerName3" /></xsl:if></xsl:for-each></xsl:variable>
                    //gameLayerName4=<xsl:value-of select="$gameLayerName4" />
                    <xsl:variable name="gameLayerName5" ><xsl:call-template name="after-lastIndexOf" ><xsl:with-param name="string" ><xsl:value-of select="$gameLayerName4" /></xsl:with-param><xsl:with-param name="char" select="' '" /></xsl:call-template></xsl:variable>
                    //gameLayerName5=<xsl:value-of select="$gameLayerName5" />
                    <xsl:variable name="gameLayerName" ><xsl:call-template name="after-lastIndexOf" ><xsl:with-param name="string" ><xsl:value-of select="$gameLayerName5" /></xsl:with-param><xsl:with-param name="char" select="'('" /></xsl:call-template></xsl:variable>
                    //gameLayerName=<xsl:value-of select="$gameLayerName" />

                    <xsl:variable name="hasGameLayer2" ><xsl:for-each select="parameters" ><xsl:if test="position() = 4" ><xsl:if test="contains(text(), '.')" ><xsl:if test="not(contains($gameLayerName5, 'Variable('))" >found</xsl:if></xsl:if></xsl:if></xsl:for-each></xsl:variable>
                    
                    <xsl:if test="contains($hasGameLayer2, 'found') and (key('objectsByName', $gameLayerName) or key('objectsGroupsByName', $gameLayerName))" >

                <xsl:variable name="hasObjectGroup" >
<!--                    <xsl:for-each select="//objectsGroups" ><xsl:if test="name = $gameLayerName" >found</xsl:if></xsl:for-each>-->
                    <xsl:for-each select="key('objectsGroupsByName', $gameLayerName)" >found</xsl:for-each>
                </xsl:variable>
                                                
                        <xsl:variable name="gdObjectFactory" >GD<xsl:call-template name="objectFactory" ><xsl:with-param name="name" ><xsl:value-of select="$gameLayerName" /></xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param></xsl:call-template>GDObjectsFactory.<xsl:value-of select="$gameLayerName" /></xsl:variable>

                   <xsl:if test="not(contains($shouldSkipParams, 'found'))" >
                //hasObjectGroup=<xsl:value-of select="$hasObjectGroup" />
                <xsl:if test="contains($hasObjectGroup, 'found')" >
                    //This code should probably never be used - it is here to compile with at least some possible logic 2
                    final BasicArrayList gdGameLayerList = (BasicArrayList) <xsl:call-template name="globals" >
                        <xsl:with-param name="name" >
                            <xsl:value-of select="$gameLayerName" />
                        </xsl:with-param>
                    </xsl:call-template>.<xsl:value-of select="$gameLayerName" />GDGameLayerListOfList.get(0);
                    final GDGameLayer <xsl:value-of select="$gameLayerName" />GDGameLayer = (GDGameLayer) gdGameLayerList.get(0);
                </xsl:if>
                                       
                <xsl:if test="not(contains($hasObjectGroup, 'found'))" >
                    final GDGameLayer <xsl:value-of select="$gameLayerName" />GDGameLayer = (GDGameLayer) <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="$gameLayerName" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$gameLayerName" />GDGameLayerList.get(0);
                </xsl:if>
                        
                    final <xsl:value-of select="$gdObjectFactory" /><xsl:text> </xsl:text><xsl:value-of select="$gameLayerName" /> = (<xsl:value-of select="$gdObjectFactory" />) <xsl:value-of select="$gameLayerName" />GDGameLayer.gdObject;
                    </xsl:if>

                    </xsl:if>
                        
                        <xsl:variable name="gdObjectFactory" >GD<xsl:call-template name="objectFactory" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param></xsl:call-template>GDObjectsFactory.<xsl:value-of select="$name" /></xsl:variable>

                        final <xsl:value-of select="$gdObjectFactory" /><xsl:text> </xsl:text><xsl:value-of select="$name" /> = (<xsl:value-of select="$gdObjectFactory" />) ((GDObjectFactory) this.gdObjectsFactory.<xsl:value-of select="$name" />GDObjectFactoryList.get(createIndex)).get(
                    //Objects have name - <xsl:value-of select="$name" />/<xsl:value-of select="$spriteName" />
                            <xsl:if test="contains($objectsAsString, $spriteName)" >
                                //(int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Width(0) / 1.44f),
                                //(int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height(0) / 1.44f),
                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Width(0))) ==
                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height(0))) ? 
                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height(0))) :
                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height(0)) * scale)
                                ,
                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Width(0))) ==
                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height(0))) ? 
                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height(0))) :
                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height(0)) * scale)
                                ,
                            </xsl:if>
                            <xsl:if test="contains($objectsGroupsAsString, $name)" >
                                
                                <xsl:text>&#10;</xsl:text>
                                <xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.get<xsl:value-of select="$name" />Height(createIndex),
                                <xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.get<xsl:value-of select="$name" />Height(createIndex),

                            </xsl:if>
                    
                            <xsl:if test="not(contains($objectsAsString, $spriteName) or contains($objectsGroupsAsString, $name))" >
                                //createByNameGDObject - Object was not a Sprite or params where null 
<!--                                //- <xsl:value-of select="$objectsAsString" /> - <xsl:value-of select="$objectsGroupsAsString" />-->
                                0, 0,
                            </xsl:if>
                            createString
                    );
 
                    <xsl:value-of select="$name" />.set(
                    <xsl:for-each select="parameters" >
                        <xsl:if test="position() != 2 and position() != 3" >
                            <xsl:if test="position() != last()" >
                                <xsl:if test="string-length(text()) = 0" >
                                    stringUtil.EMPTY_STRING
                                </xsl:if>
                                <xsl:if test="string-length(text()) > 0" >
                                    <xsl:call-template name="string-replace-all" >
                                        <xsl:with-param name="text" >
                                    <xsl:call-template name="string-replace-all" >
                                        <xsl:with-param name="text" >
                                    <!-- //TWB - Hack -->
                                    <xsl:call-template name="string-replace-all" >
                                        <xsl:with-param name="text" >
                                            <xsl:value-of select="text()" />
                                        </xsl:with-param>                                
                                        <xsl:with-param name="find" >.placementIndex]]</xsl:with-param>
                                        <xsl:with-param name="replacementText" >.placementIndex]]</xsl:with-param>
                                    </xsl:call-template>
                                        </xsl:with-param>                                
                                        <xsl:with-param name="find" >&quot;&quot;</xsl:with-param>
                                        <xsl:with-param name="replacementText" >stringUtil.EMPTY_STRING</xsl:with-param>
                                    </xsl:call-template>
                                        </xsl:with-param>
                                        <xsl:with-param name="find" ><xsl:value-of select="$quote" /></xsl:with-param>
                                        <xsl:with-param name="replacementText" ></xsl:with-param>
                                    </xsl:call-template>
                                </xsl:if>,
                            </xsl:if>                            
                        </xsl:if>
                    </xsl:for-each>
                            //createByNameGDObject - //zOrder is not available for create by name - <xsl:value-of select="zOrder" />
                    <xsl:for-each select="parameters" >
                        <xsl:if test="position() = last()" >
                            //createByNameGDObject - //zOrder - <xsl:value-of select="zOrder" />
                            //last=<xsl:value-of select="text()" /> (Base Layer is emtpy)
                            <xsl:variable name="doubleQuote" >""</xsl:variable>
                            <xsl:choose>
                                <xsl:when test="contains(., 'Below')">5</xsl:when>
                                <xsl:when test="contains(., 'Above')">7</xsl:when>
                                <xsl:when test="contains(., 'Overlay') or contains(., 'gui') or contains(., 'UI')">Integer.MAX_VALUE - 1</xsl:when>
                                <xsl:when test="contains(., 'Top')">Integer.MAX_VALUE</xsl:when>
                                <xsl:otherwise><xsl:call-template name="createdBaseDepth"/></xsl:otherwise>
                            </xsl:choose>
                        </xsl:if>
                    </xsl:for-each>);
                    <xsl:value-of select="$name"/>.gdLayerName = "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="translate(parameters[last()], '&quot;&#13;&#10;', '')"/></xsl:call-template>";
                    <xsl:value-of select="$name"/>.placementDepthBase = this.globals.instructions.layerDepthOffset(<xsl:value-of select="$name"/>.gdLayerName);

                    <xsl:if test="$name = 'player_bullet'" >
                    //TWB - Hack
                    //stringBuilder.delete(0, stringBuilder.length());
                    //this.logUtil.put(stringBuilder.append("<xsl:value-of select="$nodeAsString" />").append(commonSeps.SPACE).append(<xsl:value-of select="$name" />.name)<xsl:for-each select="parameters" ><xsl:if test="position() != 2" ><xsl:if test="position() != last()" ><xsl:if test="string-length(text()) > 0" >.append("<xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="text()" /></xsl:with-param><xsl:with-param name="find" ><xsl:value-of select="$quote" /></xsl:with-param><xsl:with-param name="replacementText" >'</xsl:with-param></xsl:call-template>: ").append(<xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="text()" /></xsl:with-param><xsl:with-param name="find" ><xsl:value-of select="$quote" /></xsl:with-param><xsl:with-param name="replacementText" ></xsl:with-param></xsl:call-template>)</xsl:if></xsl:if><xsl:if test="position() = last()" ><xsl:if test="string-length(text()) = 0" >.toString()</xsl:if><xsl:if test="string-length(text()) > 0" >.append("<xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="text()" /></xsl:with-param><xsl:with-param name="find" ><xsl:value-of select="$quote" /></xsl:with-param><xsl:with-param name="replacementText" >'</xsl:with-param></xsl:call-template>: ").append(<xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="text()" /></xsl:with-param><xsl:with-param name="find" ><xsl:value-of select="$quote" /></xsl:with-param><xsl:with-param name="replacementText" ></xsl:with-param></xsl:call-template>).toString()</xsl:if></xsl:if></xsl:if></xsl:for-each>, this, this.commonStrings.PROCESS);
                    //final int size2 = this.globals.player_bulletGDGameLayerList.size();
                    //for(int index2 = 0; index2 <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size2; index2++) {
                        //stringBuilder.delete(0, stringBuilder.length());
                        //this.logUtil.put(stringBuilder.append("<xsl:value-of select="$nodeAsString" />").append(commonSeps.SPACE).append(<xsl:value-of select="$name" />.name).append(commonSeps.SPACE).append(index2).append('\"').append(this.globals.player_bulletGDGameLayerList.get(index2)).toString(), this, this.commonStrings.PROCESS);
                    //}
                    </xsl:if>
                    
<!--
                    <xsl:if test="contains($objectsAsString, $spriteName)" >
                    //We may need to set a dimension for each image/animation. CreateAssign 
                    //<xsl:value-of select="$name" />.canvasWidth = <xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Width(0);
                    //<xsl:value-of select="$name" />.canvasHeight = <xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height(0);
                    </xsl:if>
                    <xsl:if test="contains($objectsGroupsAsString, $name)" >
                    //We may need to set a dimension for each image/animation. CreateAssign 
                    //<xsl:value-of select="$name" />.canvasWidth = ((Image[]) <xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />ImageArrayList.get(createIndex))[0].getHeight();
                    //<xsl:value-of select="$name" />.canvasHeight = ((Image[]) <xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />ImageArrayList.get(createIndex))[0].getHeight();
                    </xsl:if>
-->

                    //this.logUtil.put(<xsl:value-of select="$name" />.toString(), this, this.commonStrings.PROCESS);
                    <xsl:if test="not(contains($objectsAsString, $spriteName) or contains($objectsGroupsAsString, $name))" >
                        //objectsAsString=<xsl:value-of select="$objectsAsString" />
                        //this.logUtil.putF("GDObject:<xsl:value-of select="$name" /> != <xsl:value-of select="$spriteName" />", this, this.commonStrings.PROCESS);
                    </xsl:if>

    </xsl:template>

    <xsl:template name="createByNameGDObject3" >
        <xsl:param name="layoutIndex" />
        <xsl:param name="objectsAsString" />
        <xsl:param name="objectsGroupsAsString" />
        <xsl:param name="nodeAsString" />

        <xsl:variable name="quote" >"</xsl:variable>
                    <xsl:variable name="name" ><xsl:for-each select="parameters" ><xsl:if test="position() = 2" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                    <xsl:variable name="spriteName" >,Sprite:<xsl:value-of select="$name" />,</xsl:variable>
                    <xsl:variable name="textInputName" >,TextInput::TextInputObject:<xsl:value-of select="$name" />,</xsl:variable>

                    //createByNameGDObject3 - <xsl:value-of select="$name" />
                        
                    <xsl:variable name="hasGameLayer2" ><xsl:for-each select="parameters" ><xsl:if test="position() = 4" ><xsl:if test="contains(text(), '.')" >found</xsl:if></xsl:if></xsl:for-each></xsl:variable>

                    <xsl:variable name="gameLayerName3" ><xsl:for-each select="parameters" ><xsl:if test="position() = 4" ><xsl:value-of select="substring-before(text(), '.')" /></xsl:if></xsl:for-each></xsl:variable>
                    //gameLayerName3=<xsl:value-of select="$gameLayerName3" />
                    <xsl:variable name="gameLayerName4" ><xsl:for-each select="parameters" ><xsl:if test="position() = 4 and contains(text(), '-')" ><xsl:value-of select="substring-after($gameLayerName3, '-')" /></xsl:if><xsl:if test="position() = 4 and not(contains($gameLayerName3, '-'))" ><xsl:value-of select="$gameLayerName3" /></xsl:if></xsl:for-each></xsl:variable>
                    //gameLayerName4=<xsl:value-of select="$gameLayerName4" />
                    <xsl:variable name="gameLayerName5" ><xsl:call-template name="after-lastIndexOf" ><xsl:with-param name="string" ><xsl:value-of select="$gameLayerName4" /></xsl:with-param><xsl:with-param name="char" select="' '" /></xsl:call-template></xsl:variable>
                    //gameLayerName5=<xsl:value-of select="$gameLayerName5" />                    
                    <xsl:variable name="gameLayerName" ><xsl:call-template name="after-lastIndexOf" ><xsl:with-param name="string" ><xsl:value-of select="$gameLayerName5" /></xsl:with-param><xsl:with-param name="char" select="'('" /></xsl:call-template></xsl:variable>
                    //gameLayerName=<xsl:value-of select="$gameLayerName" />
                        
                        <xsl:variable name="gdObjectFactory" >GD<xsl:call-template name="objectFactory" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param></xsl:call-template>GDObjectsFactory.<xsl:value-of select="$name" /></xsl:variable>

                        final <xsl:value-of select="$gdObjectFactory" /><xsl:text> </xsl:text><xsl:value-of select="$name" /> = (<xsl:value-of select="$gdObjectFactory" />) ((GDObjectFactory) this.gdObjectsFactory.<xsl:value-of select="$name" />GDObjectFactoryList.get(createIndex)).get(
                    //Objects have name - <xsl:value-of select="$name" />/<xsl:value-of select="$spriteName" />
                            <xsl:if test="contains($objectsAsString, $spriteName)" >
                                //(int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Width(0) / 1.44f),
                                //(int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height() / 1.44f),
                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Width(0))) ==
                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height(0))) ? 
                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height(0))) :
                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height(0)) * scale)
                                ,
                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Width(0))) ==
                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height(0))) ? 
                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height(0))) :
                                ((int) (<xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height(0)) * scale)
                                ,
                            </xsl:if>
                            <xsl:if test="contains($objectsGroupsAsString, $name)" >
                                
                                <xsl:text>&#10;</xsl:text>
                                <xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.get<xsl:value-of select="$name" />Height(createIndex),
                                <xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="$name" /></xsl:with-param></xsl:call-template>.get<xsl:value-of select="$name" />Height(createIndex),

                            </xsl:if>
                    
                            <xsl:if test="not(contains($objectsAsString, $spriteName) or contains($objectsGroupsAsString, $name))" >
                                //createByNameGDObject3 - Object was not a Sprite or params where null
<!--                                //- <xsl:value-of select="$objectsAsString" /> - <xsl:value-of select="$objectsGroupsAsString" />-->
                                0, 0,
                            </xsl:if>
                            createString
                    );
                    
                    <xsl:value-of select="$name" />.set(
                    <xsl:for-each select="parameters" >
                        <xsl:if test="position() != 2 and position() != 3" >
                            <xsl:if test="position() != last()" >
                                <xsl:if test="string-length(text()) = 0" >
                                    stringUtil.EMPTY_STRING
                                </xsl:if>
                                <xsl:if test="string-length(text()) > 0" >
                                    <xsl:call-template name="string-replace-all" >
                                        <xsl:with-param name="text" >
                                    <xsl:call-template name="string-replace-all" >
                                        <xsl:with-param name="text" >
                                    <!-- //TWB - Hack -->
                                    <xsl:call-template name="string-replace-all" >
                                        <xsl:with-param name="text" >
                                            <xsl:value-of select="text()" />
                                        </xsl:with-param>                                
                                        <xsl:with-param name="find" >.placementIndex]]</xsl:with-param>
                                        <xsl:with-param name="replacementText" >.placementIndex]]</xsl:with-param>
                                    </xsl:call-template>
                                        </xsl:with-param>                                
                                        <xsl:with-param name="find" >&quot;&quot;</xsl:with-param>
                                        <xsl:with-param name="replacementText" >stringUtil.EMPTY_STRING</xsl:with-param>
                                    </xsl:call-template>
                                        </xsl:with-param>
                                        <xsl:with-param name="find" ><xsl:value-of select="$quote" /></xsl:with-param>
                                        <xsl:with-param name="replacementText" ></xsl:with-param>
                                    </xsl:call-template>
                                </xsl:if>,
                            </xsl:if>                            
                        </xsl:if>
                    </xsl:for-each>
                            //zOrder is not available for create by name - <xsl:value-of select="zOrder" />
                    <xsl:for-each select="parameters" >
                        <xsl:if test="position() = last()" >
                            //createByNameGDObject3 - //zOrder - <xsl:value-of select="zOrder" />
                            //last=<xsl:value-of select="text()" /> (Base Layer is emtpy)
                            <xsl:variable name="doubleQuote" >""</xsl:variable>
                            <xsl:choose>
                                <xsl:when test="contains(., 'Below')">5</xsl:when>
                                <xsl:when test="contains(., 'Above')">7</xsl:when>
                                <xsl:when test="contains(., 'Overlay') or contains(., 'gui') or contains(., 'UI')">Integer.MAX_VALUE - 1</xsl:when>
                                <xsl:when test="contains(., 'Top')">Integer.MAX_VALUE</xsl:when>
                                <xsl:otherwise><xsl:call-template name="createdBaseDepth"/></xsl:otherwise>
                            </xsl:choose>
                        </xsl:if>
                    </xsl:for-each>);
                    <xsl:value-of select="$name"/>.gdLayerName = "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="translate(parameters[last()], '&quot;&#13;&#10;', '')"/></xsl:call-template>";
                    <xsl:value-of select="$name"/>.placementDepthBase = this.globals.instructions.layerDepthOffset(<xsl:value-of select="$name"/>.gdLayerName);
                                        
                    <xsl:if test="contains($objectsAsString, $spriteName)" >
                    //We may need to set a dimension for each image/animation. CreateAssign 
                    //<xsl:value-of select="$name" />.canvasWidth = <xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Width(0);
                    //<xsl:value-of select="$name" />.canvasHeight = <xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />Height(0);
                    </xsl:if>
                    <xsl:if test="contains($objectsGroupsAsString, $name)" >
                    //We may need to set a dimension for each image/animation. CreateAssign 
                    //<xsl:value-of select="$name" />.canvasWidth = ((Image[]) <xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />ImageArrayList.get(createIndex))[0].getHeight();
                    //<xsl:value-of select="$name" />.canvasHeight = ((Image[]) <xsl:call-template name="globalImageResource" ><xsl:with-param name="name" ><xsl:value-of select="name" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="$name" />ImageArrayList.get(createIndex))[0].getHeight();
                    </xsl:if>

                    //this.logUtil.put(<xsl:value-of select="$name" />.toString(), this, this.commonStrings.PROCESS);
                    <xsl:if test="not(contains($objectsAsString, $spriteName) or contains($objectsGroupsAsString, $name))" >
                        //objectsAsString=<xsl:value-of select="$objectsAsString" />
                        //this.logUtil.putF("GDObject:<xsl:value-of select="$name" /> != <xsl:value-of select="$spriteName" />", this, this.commonStrings.PROCESS);
                    </xsl:if>

    </xsl:template>

    <xsl:template name="actionsProcessing" >
        <xsl:param name="layoutIndex" />
        <xsl:param name="methodCall" />
        <xsl:param name="pickedObject" select="/.."/>
        <xsl:param name="parentParam" />
        <xsl:param name="parentParam2" />

                        <xsl:variable name="hasCreateOrCreateByName" ><xsl:for-each select="actions" ><xsl:if test="type/value = 'Create' or type/value = 'CreateByName'" >found</xsl:if></xsl:for-each></xsl:variable>
                        <xsl:variable name="createNodeId" ><xsl:for-each select="actions[type/value = 'Create' or type/value = 'CreateByName'][1]" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:for-each></xsl:variable>

                        <xsl:if test="contains($hasCreateOrCreateByName, 'found')" >
                        //Create/CreateByName first createNodeId=<xsl:value-of select="$createNodeId" />
                        <xsl:for-each select="actions" >
                            <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                            <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                            <xsl:if test="type/value = 'Create' or type/value = 'CreateByName'" >
                                //Action nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                                <xsl:variable name="param2" ><xsl:for-each select="parameters" ><xsl:if test="position() = 2" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                                <xsl:text>&#10;</xsl:text>
                                //GDGameLayer <xsl:value-of select="$param2" />GameLayer<xsl:value-of select="position()" />;
                            </xsl:if>
                        </xsl:for-each>
                        
                        <xsl:for-each select="actions[not(preceding-sibling::actions[type/value='SendAsyncRequest' and type/await='true' and not(../events) and not(../actions[type/value='Create' or type/value='CreateByName']) and count(../actions[type/await='true'])=1])]" >
                            <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                            <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                            //Action nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                            <xsl:text>&#10;</xsl:text>
                            <xsl:choose>
                            <xsl:when test="type/value = 'Create' or type/value = 'CreateByName'" >
                                <xsl:if test="$methodCall != 'processReleased()'" >
                                //this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].process<xsl:if test="not(contains($parentParam, 'gameLayerArray'))" >Create</xsl:if><xsl:if test="string-length($parentParam) > 0" >GD(<xsl:value-of select="$parentParam" /><xsl:if test="string-length($parentParam2) > 0" >, <xsl:value-of select="$parentParam2" /></xsl:if></xsl:if><xsl:if test="string-length($parentParam) = 0" >(</xsl:if>);
                                this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].process<xsl:if test="not(contains($parentParam, 'gameLayerArray'))" >Create</xsl:if><xsl:if test="string-length($parentParam) > 0" >GD(this.gameGlobals.tempGameLayerArray</xsl:if><xsl:if test="string-length($parentParam) = 0" >(</xsl:if>);
                                <xsl:variable name="param2" ><xsl:for-each select="parameters" ><xsl:if test="position() = 2" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                                <xsl:variable name="id" ><xsl:for-each select="/game/layouts" ><xsl:if test="$layoutIndex = position() - 1" ><xsl:for-each select="objects" ><xsl:if test="$param2 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each><xsl:for-each select="objectsGroups" ><xsl:if test="$param2 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:if></xsl:for-each><xsl:for-each select="/game" ><xsl:for-each select="objects" ><xsl:if test="$param2 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each><xsl:for-each select="objectsGroups" ><xsl:if test="$param2 = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:for-each></xsl:variable>
                                //<xsl:value-of select="$param2" />GameLayer<xsl:value-of select="position()" /> = this.gameGlobals.tempGameLayerArray[<xsl:value-of select="count(//objectsGroups[number(substring(generate-id(), 2) - 65536) &lt; $id]) + count(//objects[number(substring(generate-id(), 2) - 65536) &lt; $id])" />];
                                </xsl:if>
                                <xsl:if test="$methodCall = 'processReleased()'" >
                                //Create/CreateByName do not have processReleased()
                                </xsl:if>
                            </xsl:when>
                            <xsl:when test="$createNodeId > number(substring(generate-id(), 2) - 65536)" >
                                //This is called before Create/CreateByName
                                this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].<xsl:choose><xsl:when test="$pickedObject and parameters[1] = $pickedObject">processIndex(hitIndex)</xsl:when><xsl:otherwise><xsl:value-of select="$methodCall" /></xsl:otherwise></xsl:choose>;
                            </xsl:when>
                            <xsl:otherwise>
                                
                                <xsl:variable name="hasParamWithCreateObjectOrGroupInIt" >
                                    <xsl:for-each select="../actions" >
                                        <xsl:if test="type/value = 'Create' or type/value = 'CreateByName'" >
                                            <xsl:variable name="param2" ><xsl:for-each select="parameters" ><xsl:if test="position() = 2" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                                            <xsl:if test="contains($parametersAsString0, $param2)" >found</xsl:if>
                                        </xsl:if>
                                    </xsl:for-each>
                                </xsl:variable>
                                
                                <xsl:if test="contains($hasParamWithCreateObjectOrGroupInIt, 'found')" >
                                <xsl:if test="contains($methodCall, 'processGD')" >
                                //TWB - this uses the create gameLayer and not the same params as: <xsl:value-of select="$methodCall" />
                                </xsl:if>
                                <xsl:if test="not(contains($methodCall, 'processGD'))" >
                                //This uses the create gameLayer and not: <xsl:value-of select="$methodCall" />
                                </xsl:if>
                                <xsl:text>&#10;</xsl:text>
                                
                                <xsl:variable name="createParams" >
                                    <xsl:for-each select="../actions" >
                                        <xsl:if test="type/value = 'Create' or type/value = 'CreateByName'" >
                                            <xsl:variable name="param2" ><xsl:for-each select="parameters" ><xsl:if test="position() = 2" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                                            <xsl:if test="contains($parametersAsString0, $param2)" ><xsl:value-of select="$param2" />GameLayer<xsl:value-of select="position()" />,</xsl:if>
                                        </xsl:if>
                                    </xsl:for-each>
                                </xsl:variable>
                                
                                <xsl:variable name="totalParams" >
                                <xsl:call-template name="count" >
                                    <xsl:with-param name="text" ><xsl:value-of select="$createParams" /></xsl:with-param>
                                    <xsl:with-param name="char" >,</xsl:with-param>
                                </xsl:call-template>
                                </xsl:variable>

                                //createParams=<xsl:value-of select="$createParams" />
<!--                                //totalParams=<xsl:value-of select="$totalParams" /> <xsl:value-of select="number($totalParams)" /> <xsl:if test="number($totalParams) = 1" >Exactly 1 param</xsl:if><xsl:if test="number($totalParams) > 1" >More than 1 param</xsl:if>-->

                                <xsl:if test="number($totalParams) = 1" ><xsl:if test="contains($methodCall, 'processGD')" >//Using first parent param from <xsl:value-of select="$methodCall" /></xsl:if><xsl:if test="not(contains($methodCall, 'processGD'))" >//Using create param as the first param</xsl:if></xsl:if>
                                
<!--                                Hack Start-->
                                <xsl:variable name="nodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
                                <xsl:variable name="closestParentEventWithParams" >
                                <xsl:call-template name="closestParentEventWithParams" >
                                    <xsl:with-param name="totalRecursions" >0</xsl:with-param>
                                    <xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param>
                                </xsl:call-template>
                                </xsl:variable>
                                //closestParentEventWithParams=<xsl:value-of select="$closestParentEventWithParams" />

                                <xsl:if test="contains($closestParentEventWithParams, 'Distance')" >
                                    //TWB - temp hack for param swap testing
                                </xsl:if>                                                                
                                <xsl:variable name="param4" ><xsl:for-each select="parameters" ><xsl:if test="position() = 4" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                                <xsl:variable name="selectedParentParam" >
                                    <xsl:if test="contains($closestParentEventWithParams, 'Distance')" >
                                    <xsl:variable name="distanceProcessGDParamOne" ><xsl:call-template name="distanceProcessGDParamOne" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>
                                    <xsl:variable name="distanceProcessGDParamTwo" ><xsl:call-template name="distanceProcessGDParamTwo" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>
                                    <xsl:choose>
                                    <xsl:when test="contains($param4, $distanceProcessGDParamOne)" ><xsl:value-of select="$parentParam" /></xsl:when>
                                    <xsl:when test="contains($param4, $distanceProcessGDParamTwo) and string-length($parentParam2) > 0" ><xsl:value-of select="$parentParam2" /></xsl:when>
                                    <xsl:otherwise><xsl:value-of select="$parentParam" /></xsl:otherwise>
                                    </xsl:choose>
                                    </xsl:if>
                                    <xsl:if test="not(contains($closestParentEventWithParams, 'Distance'))" ><xsl:value-of select="$parentParam" /></xsl:if>
                                </xsl:variable>

                                //selectedParentParam=<xsl:value-of select="$selectedParentParam" />
<!--                                Hack End-->

                                <xsl:variable name="params" >
                                    <xsl:if test="number($totalParams) = 1" ><xsl:if test="contains($methodCall, 'processGD')" ><xsl:value-of select="$selectedParentParam" />, </xsl:if><xsl:if test="not(contains($methodCall, 'processGD'))" ><xsl:value-of select="$createParams" /> </xsl:if><xsl:value-of select="$createParams" /></xsl:if>
                                    <xsl:if test="number($totalParams) > 1" ><xsl:value-of select="$createParams" /></xsl:if>
                                </xsl:variable>
                                //params=<xsl:value-of select="$params" />
                                <xsl:if test="$methodCall != 'processReleased()'" >
                                <xsl:if test="not(contains($parentParam, 'gameLayerArray'))" >
                                this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processGD(this.gameGlobals.tempGameLayerArray);
                                </xsl:if>
                                <xsl:if test="contains($parentParam, 'gameLayerArray')" >
                                this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processGD(gameLayerArray);
                                </xsl:if>
                                </xsl:if>
                                <xsl:if test="$methodCall = 'processReleased()'" >
                                <xsl:if test="not(contains($parentParam, 'gameLayerArray'))" >
                                this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processReleased();
                                </xsl:if>
                                <xsl:if test="contains($parentParam, 'gameLayerArray')" >
                                this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processReleased();
                                </xsl:if>
                                </xsl:if>
                                
                                </xsl:if>
                                <xsl:if test="not(contains($hasParamWithCreateObjectOrGroupInIt, 'found'))" >
                                //This is called after Create/CreateByName but does not have the Create/CreatByName Object or Group in it
                                this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].<xsl:choose><xsl:when test="$pickedObject and parameters[1] = $pickedObject">processIndex(hitIndex)</xsl:when><xsl:otherwise><xsl:value-of select="$methodCall" /></xsl:otherwise></xsl:choose>;
                                </xsl:if>
                            </xsl:otherwise>
                            </xsl:choose>
                        </xsl:for-each>
                        <xsl:for-each select="actions" >
                            <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                            <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                            <xsl:text>&#10;</xsl:text>
                            <xsl:if test="type/value = 'Create' or type/value = 'CreateByName'" >
                            //Action nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                            <xsl:if test="$methodCall != 'processReleased()'" >
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].processEnd();
                            </xsl:if>
                            <xsl:if test="$methodCall = 'processReleased()'" >
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].<xsl:choose><xsl:when test="$pickedObject and parameters[1] = $pickedObject">processIndex(hitIndex)</xsl:when><xsl:otherwise><xsl:value-of select="$methodCall" /></xsl:otherwise></xsl:choose>;
                            </xsl:if>
                            </xsl:if>
                        </xsl:for-each>
                        </xsl:if>
                        
                        <xsl:if test="not(contains($hasCreateOrCreateByName, 'found'))" >
                        <xsl:for-each select="actions[not(preceding-sibling::actions[type/value='SendAsyncRequest' and type/await='true' and not(../events) and not(../actions[type/value='Create' or type/value='CreateByName']) and count(../actions[type/await='true'])=1])]" >
                            <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                            <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                            //Action nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="type/value" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                            <xsl:text>&#10;</xsl:text>
                            //Action - //<xsl:value-of select="type/value" /> - call
                            <xsl:choose>
                                <xsl:when test="../events and $methodCall='process()' and ancestor::layouts and (not(../conditions) or ../conditions[type/value='ObjectStack::ObjectStack::Height']) and ../actions[type/value='Wait'] and not(../actions[type/value='Wait' and not(number(parameters[1])=number(parameters[1]))]) and not(../actions[type/value='Create' or type/value='CreateByName']) and not(ancestor::events[type='BuiltinCommonInstructions::ForEach']) and preceding-sibling::actions[type/value='Wait'] and not(type/value='Wait')">
                            this.globals.instructions.afterSeconds(<xsl:value-of select="sum(preceding-sibling::actions[type/value='Wait']/parameters[1])"/>,
                                this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />]);
                                </xsl:when>
                                <xsl:when test="ancestor::layouts and not(../events) and count(../actions[type/value='Wait']) &gt; 1 and not(../actions[type/value='Wait' and not(number(parameters[1])=number(parameters[1]))]) and preceding-sibling::actions[type/value='Wait'] and not(type/value='Wait')">
                            this.globals.instructions.afterSeconds(<xsl:value-of select="sum(preceding-sibling::actions[type/value='Wait']/parameters[1])"/>,
                                this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />]);
                                </xsl:when>
                                <xsl:when test="ancestor::layouts and not(../events) and (type/value='SetStringVariable' or type/value='Scene') and not(following-sibling::actions) and preceding-sibling::actions[1][type/value='Wait' and number(parameters[1])=number(parameters[1])]">
                            this.globals.instructions.afterSeconds(<xsl:value-of select="number(preceding-sibling::actions[1]/parameters[1])"/>,
                                this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />]);
                                </xsl:when>
                                <xsl:otherwise>
                            this.gameGlobals.nodeArray[this.gameGlobals.NODE_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />].<xsl:choose><xsl:when test="$pickedObject and parameters[1] = $pickedObject">processIndex(hitIndex)</xsl:when><xsl:otherwise><xsl:value-of select="$methodCall" /></xsl:otherwise></xsl:choose>;
                                </xsl:otherwise>
                            </xsl:choose>
                        </xsl:for-each>
                        </xsl:if>

    </xsl:template>

    <xsl:template name="paramIndexedArray" >
        <xsl:param name="createdObjectsAsString" />
        <xsl:variable name="name2" ><xsl:value-of select="substring-before(text(), '.')" /></xsl:variable><xsl:variable name="key" >,<xsl:value-of select="$name2" />,</xsl:variable><xsl:if test="contains($createdObjectsAsString, $key)" ><xsl:value-of select="$name2" /></xsl:if>
    </xsl:template>
    <xsl:template name="paramIndexedArray2" >
        <xsl:param name="createdObjectsAsString" />
        <xsl:variable name="name2" ><xsl:value-of select="text()" /></xsl:variable><xsl:variable name="key" >,<xsl:value-of select="$name2" />,</xsl:variable><xsl:if test="contains($createdObjectsAsString, $key)" ><xsl:value-of select="$name2" /></xsl:if>
    </xsl:template>

    <!-- Preserve qualified object expressions while binding standalone scene variables in coordinates. -->
    <xsl:template name="createCoordinate">
        <xsl:param name="expression"/>
        <xsl:variable name="words" select="concat(' ',normalize-space(translate($expression,'()+-*/,','       ')),' ')"/>
        <xsl:variable name="source" select="substring-before($expression,'.')"/>
        <xsl:variable name="randomPick" select="ancestor::events/conditions[(type/value='PickRandomInstance' and parameters[2]=$source) or
                (type/value='ButtonStates::ButtonFSM::IsClicked' and parameters[1]=$source and not(type/inverted='true') and
                 ../events/conditions[type/value='BooleanObjectVariable' and parameters[1]=$source])][last()]"/>
        <xsl:variable name="togglePress" select="ancestor::events[conditions[type/value='MouseButtonPressed' and not(type/inverted='true')]
                and actions[type/value='SetBooleanObjectVariable' and parameters[1]=$source and parameters[3]='Toggle']
                and conditions[type/value='BooleanObjectVariable' and parameters[1]=$source] and count(conditions)=4 and conditions[type/value='BuiltinCommonInstructions::Once']
                and conditions[type/value='IsCursorOnObject' and parameters[1]=$source]]"/>
        <xsl:choose>
            <xsl:when test="$togglePress and ($expression=concat($source,'.CenterX()') or $expression=concat($source,'.CenterY()'))">
                this.globals.instructions.groupPick("<xsl:value-of select="$source"/>").gdObject.<xsl:value-of select="substring-after($expression,'.')"/>
            </xsl:when>
            <xsl:when test="$randomPick and ($expression=concat($source,'.CenterX()') or $expression=concat($source,'.CenterY()'))">
                this.globals.instructions.pickedLayer(this.globals,"<xsl:value-of select="$source"/>",<xsl:value-of select="number(substring(generate-id($randomPick),2)-65536)"/>).gdObject.<xsl:value-of select="substring-after($expression,'.')"/>
            </xsl:when>
            <!-- Use the original operand, including any quoted arguments, when the input
                 contains a GDevelop receiver or an event variable nested in arithmetic. -->
            <xsl:when test="(../following-sibling::actions[type/value='Create']/parameters[2] = substring-before(.,'.') and (contains(.,'.X()') or contains(.,'.Y()'))) or contains(.,'::this.gdUtil.') or ancestor::events/variables[type='number' and contains($words,concat(' ',name,' '))]">
                this.globals.instructions.readDecimal(this.globals,this.gameGlobals,"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="."/></xsl:call-template>")
            </xsl:when>
            <xsl:when test="(contains($expression,'.PointX(') or contains($expression,'.PointY(')) and contains($expression,'Random(')">
                this.globals.instructions.readDecimal(this.globals,this.gameGlobals,"<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="."/></xsl:call-template>")
            </xsl:when>
            <xsl:when test="contains($expression,'Raycaster3D::') and contains($expression,'Intersection')">
                this.globals.instructions.readNumber(this.globals, this.gameGlobals, "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="$expression"/></xsl:call-template>")
            </xsl:when>
            <xsl:when test="contains($expression,'round(') and contains($expression,'/') and not(contains(.,'&quot;'))">
                this.globals.instructions.readDecimal(this.globals, this.gameGlobals, "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="$expression"/></xsl:call-template>")
            </xsl:when>
            <xsl:when test="contains($expression,'.Variable(') and not(contains(.,'&quot;')) and not(contains($expression,'::'))">
                this.globals.instructions.readDecimal(this.globals, this.gameGlobals, "<xsl:call-template name="instructionLiteral"><xsl:with-param name="text" select="$expression"/></xsl:call-template>")
            </xsl:when>
            <xsl:otherwise>
                <xsl:call-template name="createCoordinateToken"><xsl:with-param name="expression" select="$expression"/></xsl:call-template>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="createCoordinateToken">
        <xsl:param name="expression"/>
        <xsl:variable name="token" select="substring-before(concat($expression, ' '), ' ')"/>
        <xsl:choose>
            <xsl:when test="(contains($token,'.PointX(globals.') or contains($token,'.PointY(globals.')) and substring-after($token,')')='' and ancestor::layouts[1]/objects[name=substring-before($token,'.')]/animations/directions/sprites[originPoint/x!=0 or originPoint/y!=0]/points[name=substring-before(substring-after($token,'(globals.'),')')]">
                this.globals.instructions.spriteWorldPoint(<xsl:value-of select="substring-before($token,'.')"/>,"<xsl:value-of select="substring-before(substring-after($token,'(globals.'),')')"/>",<xsl:value-of select="contains($token,'.PointX(')"/>)
            </xsl:when>
            <xsl:when test="contains($token,'.RectangleMovement::') and ancestor::layouts/objects/name=substring-before($token,'.')">
                <xsl:variable name="field" select="substring-before(substring-after($token,'.RectangleMovement::'),'(')"/>
                GDGameLayer.rectangleCoordinate(this.globals.<xsl:value-of select="substring-before($token,'.')"/>GDGameLayerList, "<xsl:choose><xsl:when test="starts-with($field,'this.gdUtil.')"><xsl:value-of select="substring-after($field,'this.gdUtil.')"/></xsl:when><xsl:otherwise><xsl:value-of select="$field"/></xsl:otherwise></xsl:choose>")
            </xsl:when>
            <xsl:when test="contains($token,'.Swipe::') and (contains($token,'StartPointX()') or contains($token,'StartPointY()') or contains($token,'EndPointX()') or contains($token,'EndPointY()'))">this.globals.instructions.swipePoint("<xsl:value-of select="$token"/>")</xsl:when>
            <xsl:when test="substring-after($token,'.')='PointX(globals.Center)' or substring-after($token,'.')='PointX(globals.Centre)' or substring-after($token,'.')='PointY(globals.Center)' or substring-after($token,'.')='PointY(globals.Centre)'">
                <xsl:variable name="sourceName" select="substring-before($token,'.')"/>
                <xsl:variable name="pressedSource" select="ancestor::events[1]/conditions[type/value='IsCursorOnObject' and parameters[1]=$sourceName] and ancestor::events/conditions[type/value='MouseButtonPressed'] and ancestor::layouts[1]/objects/name=$sourceName"/>
                <xsl:if test="$pressedSource">this.globals.instructions.pressedCenter(this.globals.<xsl:value-of select="$sourceName"/>GDGameLayerList,<xsl:value-of select="contains($token,'.PointX(')"/>,</xsl:if>
                <xsl:value-of select="substring-before($token,'.')"/>.Center<xsl:value-of select="substring(substring-after($token,'.Point'),1,1)"/>()<xsl:if test="$pressedSource">)</xsl:if>
            </xsl:when>
            <xsl:when test="ancestor::events/variables[type='number']/name=$token">this.globals.instructions.eventNumber("<xsl:value-of select="$token"/>")</xsl:when>
            <xsl:when test="starts-with($token,'-') and ancestor::events/variables[type='number']/name=substring($token,2)">-this.globals.instructions.eventNumber("<xsl:value-of select="substring($token,2)"/>")</xsl:when>
            <xsl:when test="starts-with($token,'-') and ancestor::layouts[1]/variables[type='number']/name=substring($token,2)">-this.globals.<xsl:value-of select="substring($token,2)"/></xsl:when>
            <xsl:when test="contains($token,'].') and ancestor::layouts[1]/variables[type='array']/name=substring-before($token,'[')">this.globals.instructions.structureNumber("<xsl:value-of select="substring-before($token,'[')"/>", "<xsl:value-of select="substring-before(substring-after($token,'['),']')"/>", "<xsl:value-of select="substring-after($token,'].')"/>")</xsl:when>
            <xsl:otherwise><xsl:if test="ancestor::layouts[1]/variables[type='number']/name=$token">this.globals.</xsl:if><xsl:value-of select="$token"/></xsl:otherwise>
        </xsl:choose>
        <xsl:if test="contains($expression, ' ')">
            <xsl:text> </xsl:text>
            <xsl:call-template name="createCoordinateToken">
                <xsl:with-param name="expression" select="substring-after($expression,' ')"/>
            </xsl:call-template>
        </xsl:if>
    </xsl:template>
    <!-- Place new base-layer objects above the background and existing base objects. -->
    <xsl:template name="createdBaseDepth">
        <xsl:variable name="creationScene" select="ancestor::layouts[1] | /game/layouts[name=current()/ancestor::externalEvents[1]/associatedLayout]"/>
        <xsl:choose>
            <xsl:when test="translate(.,'&quot;','')='Background' and $creationScene/layers[1]/name='Background'">
                <xsl:variable name="back" select="$creationScene/instances[layer='Background' and number(zOrder)=number(zOrder)]"/>
                <xsl:for-each select="$back">
                    <xsl:sort select="zOrder" data-type="number" order="descending"/>
                    <xsl:if test="position()=1"><xsl:value-of select="1+number(zOrder)"/></xsl:if>
                </xsl:for-each>
                <xsl:if test="not($back)">1</xsl:if>
            </xsl:when>
            <!-- Match the scene's 200 base-layer offset. GDevelop defaults to the highest
                 initial Z plus one unless the project uses the legacy zero default. -->
            <xsl:when test="normalize-space(translate(.,'&quot;',''))=''">
                <xsl:variable name="legacy" select="/game/properties/useDeprecatedZeroAsDefaultZOrder='true'"/>
                <xsl:variable name="base" select="$creationScene/instances[not($legacy) and not(string(layer)) and number(zOrder)=number(zOrder)]"/>
                <xsl:for-each select="$base">
                    <xsl:sort select="zOrder" data-type="number" order="descending"/>
                    <xsl:if test="position()=1"><xsl:value-of select="201 + number(zOrder)"/></xsl:if>
                </xsl:for-each>
                <xsl:if test="not($base)">200</xsl:if>
            </xsl:when>
            <xsl:otherwise>6</xsl:otherwise>
        </xsl:choose>
    </xsl:template>
</xsl:stylesheet>

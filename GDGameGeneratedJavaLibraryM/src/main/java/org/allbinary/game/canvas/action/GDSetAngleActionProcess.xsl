<?xml version="1.0" encoding="windows-1252"?>

<!--
AllBinary Open License Version 1
Copyright (c) 2022 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->

<xsl:stylesheet version="1.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >

    <!-- processGD already binds picked operands. The other entry points use the first live object. -->
    <xsl:template name="bindAngleSource">
        <xsl:param name="source"/>
        <xsl:param name="layoutIndex"/>
        <xsl:variable name="sourceType">GD<xsl:call-template name="objectFactory"><xsl:with-param name="name" select="$source/name"/><xsl:with-param name="layoutIndex" select="$layoutIndex"/></xsl:call-template>GDObjectsFactory.<xsl:value-of select="$source/name"/></xsl:variable>
                        if (this.globals.<xsl:value-of select="$source/name"/>GDGameLayerList.size() == 0) { return false; }
                        final <xsl:value-of select="$sourceType"/><xsl:text> </xsl:text><xsl:value-of select="$source/name"/> = (<xsl:value-of select="$sourceType"/>) ((GDGameLayer) this.globals.<xsl:value-of select="$source/name"/>GDGameLayerList.get(0)).gdObject;
    </xsl:template>

    <xsl:template name="setAngleActionProcess" >
        <xsl:param name="forExtension" />
        <xsl:param name="layoutIndex" />
        <xsl:param name="objectsGroupsAsString" />
        <xsl:param name="createdObjectsAsString" />

        <xsl:variable name="nodeId" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:variable>
        
        <xsl:variable name="name" ><xsl:for-each select="parameters" ><xsl:if test="position() = 1" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
        
                        <xsl:variable name="param" ><xsl:for-each select="parameters" ><xsl:if test="position() = 1" ><xsl:call-template name="addGlobalsForVariables" ><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param><xsl:with-param name="text" ><xsl:value-of select="text()" /></xsl:with-param></xsl:call-template></xsl:if></xsl:for-each></xsl:variable>

                        <!-- Dotted utility calls and decimal literals are already valid Java expressions. -->
                        <xsl:variable name="angleOwner" select="substring-before(parameters[3], '.')" />
                        <xsl:variable name="aimName" select="substring-before(substring-after(parameters[3], 'atan2('), '.AimDirectionY()')"/>
                        <xsl:variable name="aimCall">this.gdUtil.ToDeg(this.gdUtil.atan2(<xsl:value-of select="$aimName"/>.AimDirectionY(),<xsl:value-of select="$aimName"/>.AimDirectionX()))</xsl:variable>
                        <xsl:variable name="aimExpression" select="translate(parameters[3],' ','')"/>
                        <xsl:variable name="aimSource" select="ancestor::layouts[1]/objects[type='TankConfiguration::CombinedTank' and name=$aimName and $aimExpression=string($aimCall)]"/>
                        <xsl:variable name="angleExpression">
                            <xsl:choose>
                                <xsl:when test="$aimSource">Math.toDegrees(Math.atan2(<xsl:value-of select="$aimName"/>.AimDirectionY(), <xsl:value-of select="$aimName"/>.AimDirectionX()))</xsl:when>
                                <xsl:otherwise><xsl:value-of select="parameters[3]"/></xsl:otherwise>
                            </xsl:choose>
                        </xsl:variable>
                        <xsl:variable name="angleUsesObject" select="$angleOwner != '' and (key('objectsByName', $angleOwner) or key('objectsGroupsByName', $angleOwner))" />

                        <xsl:variable name="beforeSecondParam0" ><xsl:value-of select="substring-before($param, '.')" /></xsl:variable>
                        <xsl:variable name="beforeSecondParam" ><xsl:if test="contains($beforeSecondParam0, '-')" ><xsl:value-of select="substring-after($beforeSecondParam0, '-')" /></xsl:if><xsl:if test="not(contains($beforeSecondParam0, '-'))" ><xsl:value-of select="$beforeSecondParam0" /></xsl:if></xsl:variable>
                        <xsl:variable name="beforeSecondParam2" ><xsl:if test="contains($beforeSecondParam0, '-')" >-</xsl:if></xsl:variable>
                        
                        <xsl:variable name="gdObjectFactory2" >GD<xsl:call-template name="objectFactory" ><xsl:with-param name="name" ><xsl:value-of select="$beforeSecondParam" /></xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param></xsl:call-template>GDObjectsFactory.<xsl:value-of select="$beforeSecondParam" /></xsl:variable>

                        <xsl:variable name="hasObject" >
                            <xsl:for-each select="key('objectsByName', $beforeSecondParam)" >found</xsl:for-each>
                        </xsl:variable>
                        <xsl:variable name="hasObjectGroup" >
                            <xsl:for-each select="key('objectsGroupsByName', $beforeSecondParam)" >found</xsl:for-each>
                        </xsl:variable>

                        <xsl:if test="contains($hasObject, 'found') or contains($hasObjectGroup, 'found')" >
                        <xsl:if test="string-length($beforeSecondParam2)" >//beforeSecondParam2=<xsl:value-of select="$beforeSecondParam2" /></xsl:if>
                        //beforeSecondParam=<xsl:value-of select="$beforeSecondParam" />
                        </xsl:if>

                        <xsl:variable name="firstOrBeforeFourthParam" >
                            <xsl:if test="contains($hasObject, 'found') or contains($hasObjectGroup, 'found')" >
                                <xsl:value-of select="$beforeSecondParam" />
                            </xsl:if>
                            <xsl:if test="not(contains($hasObject, 'found') or contains($hasObjectGroup, 'found'))" >
                            <xsl:for-each select="parameters" >
                                <xsl:if test="position() = 1" >
                                    <xsl:value-of select="text()" />
                                </xsl:if>
                            </xsl:for-each>
                            </xsl:if>
                        </xsl:variable>
                
                    <xsl:variable name="paramOneNameObjectsGroups" ><xsl:for-each select="parameters" ><xsl:if test="position() = 1" ><xsl:call-template name="paramIndexedArray2" ><xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$objectsGroupsAsString" /></xsl:with-param></xsl:call-template><xsl:call-template name="paramIndexedArray2" ><xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$createdObjectsAsString" /></xsl:with-param></xsl:call-template></xsl:if></xsl:for-each></xsl:variable>
                    <xsl:variable name="secondParam" ><xsl:for-each select="parameters" ><xsl:if test="position() = 2" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
<!--                    <xsl:variable name="paramTwoName" ><xsl:for-each select="parameters" ><xsl:if test="position() = 4" ><xsl:if test="substring-before(text(), '.') != ''" ><xsl:call-template name="paramIndexedArray" ><xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$createdObjectsAsString" /></xsl:with-param></xsl:call-template></xsl:if></xsl:if></xsl:for-each></xsl:variable>
                    <xsl:variable name="paramTwoNameObjectsGroups" ><xsl:for-each select="parameters" ><xsl:if test="position() = 4" ><xsl:if test="substring-before(text(), '.') != ''" ><xsl:call-template name="paramIndexedArray" ><xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$objectsGroupsAsString" /></xsl:with-param></xsl:call-template></xsl:if></xsl:if></xsl:for-each></xsl:variable>-->
                    
<!--                    <xsl:variable name="gdObjectFactory" >GD<xsl:call-template name="objectFactory" ><xsl:with-param name="name" ><xsl:value-of select="$paramTwoNameObjectsGroups" /></xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param></xsl:call-template>GDObjectsFactory.<xsl:value-of select="$paramTwoNameObjectsGroups" /></xsl:variable>-->

        <xsl:variable name="gameLayerName" ><xsl:for-each select="parameters" ><xsl:if test="position() = 1" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>

                        //paramOneNameObjectsGroups=<xsl:value-of select="$paramOneNameObjectsGroups" />
                        //SetAngle - action - Change the angle of - //forExtension=<xsl:value-of select="$forExtension" />
                        <xsl:if test="not(contains($forExtension, 'found'))" >
                        @Override
                        public boolean process() throws Exception {
                            super.processStats();

                            try {

                                //this.logUtil.putF(ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);

                    <xsl:variable name="firstParamFound" ><xsl:call-template name="firstParamFound" ><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template></xsl:variable>
                    
                        <xsl:if test="$paramOneNameObjectsGroups != ''" >

                        <xsl:variable name="text" ><xsl:value-of select="$paramOneNameObjectsGroups" /></xsl:variable>
                        <xsl:variable name="id" ><xsl:for-each select="/game/layouts" ><xsl:if test="$layoutIndex = position() - 1" ><xsl:for-each select="objects" ><xsl:if test="$text = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each><xsl:for-each select="objectsGroups" ><xsl:if test="$text = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:if></xsl:for-each><xsl:for-each select="/game" ><xsl:for-each select="objects" ><xsl:if test="$text = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each><xsl:for-each select="objectsGroups" ><xsl:if test="$text = name" ><xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /></xsl:if></xsl:for-each></xsl:for-each></xsl:variable>
                        //SetAngle - <xsl:value-of select="$text" />=<xsl:value-of select="$id" /> - parent or sibling usage <xsl:value-of select="count(//objectsGroups[number(substring(generate-id(), 2) - 65536) &lt; $id])" /> + <xsl:value-of select="count(//objects[number(substring(generate-id(), 2) - 65536) &lt; $id])" />
                        GDGameLayer <xsl:value-of select="$paramOneNameObjectsGroups" />GDGameLayer = this.gameGlobals.tempGameLayerArray[<xsl:value-of select="count(//objectsGroups[number(substring(generate-id(), 2) - 65536) &lt; $id]) + count(//objects[number(substring(generate-id(), 2) - 65536) &lt; $id])" />];
                        if(<xsl:value-of select="$paramOneNameObjectsGroups" />GDGameLayer == null) {
                            <xsl:value-of select="$paramOneNameObjectsGroups" />GDGameLayer = this.gameGlobals.tempGameLayerArray[1];
                        }

                        if(<xsl:value-of select="$paramOneNameObjectsGroups" />GDGameLayer != null) {

<xsl:text>                        </xsl:text>
                        <xsl:text>&#10;</xsl:text>

                        <xsl:for-each select="parameters" ><xsl:if test="position() = 3" >
                            <xsl:if test="not(contains(text(), 'Variable('))" >
                            <xsl:if test="$angleUsesObject" >
                                Object <xsl:call-template name="paramIndexedArray" ><xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$createdObjectsAsString" /></xsl:with-param></xsl:call-template>GDGameLayer = this.nullUtil.NULL_OBJECT;
                                if(this.globals.<xsl:call-template name="paramIndexedArray" ><xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$createdObjectsAsString" /></xsl:with-param></xsl:call-template>GDGameLayerList.size() <xsl:text disable-output-escaping="yes" >&gt;</xsl:text> 0) {
                                    <xsl:call-template name="paramIndexedArray" ><xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$createdObjectsAsString" /></xsl:with-param></xsl:call-template>GDGameLayer = this.globals.<xsl:call-template name="paramIndexedArray" ><xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$createdObjectsAsString" /></xsl:with-param></xsl:call-template>GDGameLayerList.get(0);
                                }
                            </xsl:if>
                            </xsl:if>
                        </xsl:if>
                        </xsl:for-each>

                        <xsl:for-each select="parameters" ><xsl:if test="position() = 3" >
                            <xsl:if test="not(contains(text(), 'Variable('))" >
                            <xsl:if test="$angleUsesObject" >
                                if(<xsl:call-template name="paramIndexedArray" ><xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$createdObjectsAsString" /></xsl:with-param></xsl:call-template>GDGameLayer != this.nullUtil.NULL_OBJECT) {
                            </xsl:if>
                            </xsl:if>
                        </xsl:if>
                        </xsl:for-each>

                        <xsl:if test="$aimSource">
                            <xsl:call-template name="bindAngleSource">
                                <xsl:with-param name="source" select="$aimSource"/>
                                <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                            </xsl:call-template>
                        </xsl:if>
                        final short angle = (short)(                         <xsl:for-each select="parameters" ><xsl:if test="position() = 3" >
                            <xsl:if test="contains(text(), 'Variable(')" ><xsl:value-of select="substring-before(text(), 'Variable(')" />Variable(<xsl:value-of select="substring-after(text(), 'Variable(')" /></xsl:if>
                            <xsl:if test="not(contains(text(), 'Variable('))" >
                            <xsl:if test="not($angleUsesObject)" >
                                <xsl:value-of select="$angleExpression" />
                            </xsl:if>
                            <xsl:if test="$angleUsesObject" >
                                (((GDGameLayer) <xsl:call-template name="paramIndexedArray" ><xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$createdObjectsAsString" /></xsl:with-param></xsl:call-template>GDGameLayer)).gdObject.<xsl:value-of select="substring-after(text(), '.')" />
                            </xsl:if>
                            </xsl:if>
                        </xsl:if>
                        <xsl:if test="position() != last()" >
                            <xsl:text> </xsl:text>
                        </xsl:if>
                        </xsl:for-each>);
                                        
<xsl:text>                        </xsl:text><xsl:value-of select="$paramOneNameObjectsGroups" />GDGameLayer<xsl:for-each select="parameters" ><xsl:if test="position() = 1" >.gdObject.setAngle(angle</xsl:if><xsl:if test="position() = last()" >, <xsl:value-of select="$paramOneNameObjectsGroups" />GDGameLayer);<xsl:text>&#10;</xsl:text>

                            </xsl:if>
                    </xsl:for-each>
                        <xsl:text>&#10;</xsl:text>
                        
                        <xsl:for-each select="parameters" ><xsl:if test="position() = 3" >
                            <xsl:if test="not(contains(text(), 'Variable('))" >
                            <xsl:if test="$angleUsesObject" >
                                }
                            </xsl:if>
                            </xsl:if>
                        </xsl:if>
                        </xsl:for-each>                        
                        
                        } else {
                            //Needs Impl
                            if(true) throw new RuntimeException();
                        }
                    
                            /*
                        </xsl:if>
                        
                        <xsl:if test="$paramOneNameObjectsGroups = ''" >
                            
                            <xsl:variable name="gameLayerName" ><xsl:for-each select="parameters" ><xsl:if test="position() = 1" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>

                                <xsl:variable name="hasObjectGroup" >
<!--                                    <xsl:for-each select="//objectsGroups" ><xsl:if test="name = $gameLayerName" >found</xsl:if></xsl:for-each>-->
                                    <xsl:for-each select="key('objectsGroupsByName', $gameLayerName)" >found</xsl:for-each>
                                </xsl:variable>
                                                
                                <xsl:variable name="gdObjectFactory" >GD<xsl:call-template name="objectFactory" >
                                        <xsl:with-param name="name" >
                                            <xsl:value-of select="$gameLayerName" />
                                        </xsl:with-param>
                                        <xsl:with-param name="layoutIndex" >
                                            <xsl:value-of select="$layoutIndex" />
                                        </xsl:with-param>
                                    </xsl:call-template>GDObjectsFactory.<xsl:value-of select="$gameLayerName" />
                                </xsl:variable>

                                <xsl:if test="contains($hasObjectGroup, 'found')" >
                                    final BasicArrayList <xsl:value-of select="$gameLayerName" />GDGameLayerList = (BasicArrayList) <xsl:call-template name="globals" >
                                        <xsl:with-param name="name" >
                                            <xsl:value-of select="$gameLayerName" />
                                        </xsl:with-param>
                                    </xsl:call-template>.<xsl:value-of select="$gameLayerName" />GDGameLayerListOfList.get(0);
                                </xsl:if>
                        
                        final int size = <xsl:if test="not(contains($hasObjectGroup, 'found'))" ><xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="$gameLayerName" /></xsl:with-param></xsl:call-template>.</xsl:if><xsl:value-of select="$gameLayerName" />GDGameLayerList.size();
                        </xsl:if>

                        <xsl:text>&#10;</xsl:text>
                        <xsl:text>&#10;</xsl:text>
                    
                        for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> size; index++) {
                            this.processIndex(index);
                        }
                        
                        <xsl:if test="$paramOneNameObjectsGroups != ''" >
<!--                        }-->
                        */
                        </xsl:if>

                            } catch(Exception e) {
                                this.logUtil.put(this.commonStrings.EXCEPTION_LABEL + this.ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS, e);
                            }

                            return true;
                        }

                    //SetAngle
                    @Override
                    public boolean processIndex(final int index) throws Exception {
                        super.processIndexStats(index);

                        //this.logUtil.putF(ACTION_AS_STRING_AT_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> + index, this, this.commonStrings.PROCESS);

                    //Hackish method 1st param or list - 2
                        <xsl:for-each select="parameters" ><xsl:if test="position() = 3" >
                            <xsl:if test="not(contains(text(), 'Variable('))" >
                            <xsl:if test="$angleUsesObject" >
                                Object <xsl:call-template name="paramIndexedArray" ><xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$createdObjectsAsString" /></xsl:with-param></xsl:call-template>GDGameLayer = this.nullUtil.NULL_OBJECT;
                                if(this.globals.<xsl:call-template name="paramIndexedArray" ><xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$createdObjectsAsString" /></xsl:with-param></xsl:call-template>GDGameLayerList.size() <xsl:text disable-output-escaping="yes" >&gt;</xsl:text> 0) {
                                    <xsl:call-template name="paramIndexedArray" ><xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$createdObjectsAsString" /></xsl:with-param></xsl:call-template>GDGameLayer = this.globals.<xsl:call-template name="paramIndexedArray" ><xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$createdObjectsAsString" /></xsl:with-param></xsl:call-template>GDGameLayerList.get(0);
                                }
                            </xsl:if>
                            </xsl:if>
                        </xsl:if>
                        </xsl:for-each>

                        <xsl:for-each select="parameters" ><xsl:if test="position() = 3" >
                            <xsl:if test="not(contains(text(), 'Variable('))" >
                            <xsl:if test="$angleUsesObject" >
                                if(<xsl:call-template name="paramIndexedArray" ><xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$createdObjectsAsString" /></xsl:with-param></xsl:call-template>GDGameLayer != this.nullUtil.NULL_OBJECT) {
                            </xsl:if>
                            </xsl:if>
                        </xsl:if>
                        </xsl:for-each>

                        <xsl:if test="$aimSource">
                            <xsl:call-template name="bindAngleSource">
                                <xsl:with-param name="source" select="$aimSource"/>
                                <xsl:with-param name="layoutIndex" select="$layoutIndex"/>
                            </xsl:call-template>
                        </xsl:if>
                        final short angle = (short)(                         <xsl:for-each select="parameters" ><xsl:if test="position() = 3" >
                            <xsl:if test="contains(text(), 'Variable(')" ><xsl:value-of select="substring-before(text(), 'Variable(')" />Variable(<xsl:value-of select="substring-after(text(), 'Variable(')" /></xsl:if>
                            <xsl:if test="not(contains(text(), 'Variable('))" >
                            <xsl:if test="not($angleUsesObject)" >
                                <xsl:value-of select="$angleExpression" />
                            </xsl:if>
                            <xsl:if test="$angleUsesObject" >
                                (((GDGameLayer) <xsl:call-template name="paramIndexedArray" ><xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$createdObjectsAsString" /></xsl:with-param></xsl:call-template>GDGameLayer)).gdObject.<xsl:value-of select="substring-after(text(), '.')" />
                            </xsl:if>
                            </xsl:if>
                        </xsl:if>
                        <xsl:if test="position() != last()" >
                            <xsl:text> </xsl:text>
                        </xsl:if>
                        </xsl:for-each>);
                        
                    <xsl:for-each select="parameters" >
                        <xsl:if test="position() = 1" >final GDGameLayer <xsl:value-of select="$paramOneNameObjectsGroups" />GDGameLayer = (GDGameLayer) <xsl:call-template name="globals" ><xsl:with-param name="name" ><xsl:value-of select="text()" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="text()" />GDGameLayerList.get(index);<xsl:text>&#10;</xsl:text></xsl:if>
                    </xsl:for-each>                        
                                        
<xsl:text>                        </xsl:text><xsl:value-of select="$paramOneNameObjectsGroups" />GDGameLayer<xsl:for-each select="parameters" ><xsl:if test="position() = 1" >.gdObject.setAngle(angle</xsl:if><xsl:if test="position() = last()" >, <xsl:value-of select="$paramOneNameObjectsGroups" />GDGameLayer);<xsl:text>&#10;</xsl:text>

                            </xsl:if>
                    </xsl:for-each>
                        <xsl:text>&#10;</xsl:text>
                        
                        <xsl:for-each select="parameters" ><xsl:if test="position() = 3" >
                            <xsl:if test="not(contains(text(), 'Variable('))" >
                            <xsl:if test="$angleUsesObject" >
                                }
                            </xsl:if>
                            </xsl:if>
                        </xsl:if>
                        </xsl:for-each>
                        
                    <xsl:text>&#10;</xsl:text>
                         return true;
                    }
                    
                    @Override
                    public boolean processMotion(final MotionGestureEvent motionGestureEvent, final MotionGestureInput lastMotionGestureInput) throws Exception {
                        super.processMotionStats(motionGestureEvent);
                        
                        //this.logUtil.putF(ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);
                        
                        return this.process();
                    }
                        
                    @Override
                    public boolean processGD(final GDGameLayer[] gameLayerArray) throws Exception {
                        super.processGDStats(gameLayerArray);

                        //this.logUtil.putF(ACTION_AS_STRING_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" />, this, this.commonStrings.PROCESS);
                    
                        <xsl:variable name="params" ><xsl:for-each select="parameters" >//<xsl:value-of select="translate(translate(text(), '&#10;', ''), '\&#34;', '')" />,</xsl:for-each></xsl:variable>
                        <xsl:call-template name="siblingOrParentOrList" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param><xsl:with-param name="params" ><xsl:value-of select="$params" /></xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template>

                        final short angle = (short)( <xsl:for-each select="parameters" ><xsl:if test="position() = 3" >
                            <xsl:if test="contains(text(), 'Variable(')" ><xsl:value-of select="substring-before(text(), 'Variable(')" />Variable(<xsl:value-of select="substring-after(text(), 'Variable(')" /></xsl:if>
                            <xsl:if test="not(contains(text(), 'Variable('))" >
                            <xsl:if test="not($angleUsesObject)" >
                                <xsl:value-of select="$angleExpression" />
                            </xsl:if>
                            <xsl:if test="$angleUsesObject" >
                                <xsl:call-template name="paramIndexedArray" ><xsl:with-param name="createdObjectsAsString" ><xsl:value-of select="$createdObjectsAsString" /></xsl:with-param></xsl:call-template>.<xsl:value-of select="substring-after(text(), '.')" />
                            </xsl:if>
                            </xsl:if>
                        </xsl:if>
                        <xsl:if test="position() != last()" >
                            <xsl:text> </xsl:text>
                        </xsl:if>
                        </xsl:for-each>);

                        <xsl:value-of select="$name" />.setAngle(angle, <xsl:value-of select="$name" />GDGameLayer);<xsl:text>&#10;</xsl:text>

                        <xsl:call-template name="listEndings" ><xsl:with-param name="totalRecursions" >0</xsl:with-param><xsl:with-param name="layoutIndex" ><xsl:value-of select="$layoutIndex" /></xsl:with-param><xsl:with-param name="params" ><xsl:value-of select="$params" /></xsl:with-param><xsl:with-param name="nodeId" ><xsl:value-of select="$nodeId" /></xsl:with-param></xsl:call-template>

                        return true;
                    }

                        </xsl:if>

                        <xsl:if test="contains($forExtension, 'found')" >
                        @Override
                        public boolean processExtensionParams(final Object[] objectArray, final int[] intArray, final long[] longArray, final float[] floatArray) {
                            
                            //Map from object array with action params
                            final GDGameLayer gameLayer = (GDGameLayer) objectArray[1];
                            this.processGDGameLayer(gameLayer, intArray[3], intArray[5]);

                            return true;
                        }
                        </xsl:if>

                        @Override
                        public void processGDGameLayer(final GDGameLayer gameLayer, final int x, final int y) {
                            final GDObject gdObject = gameLayer.gdObject;
                            this.processGDObject(gdObject, x, y);
                        }

                        @Override
                        public void processGDObject(final GDObject gdObject, final int x, final int y) {
                            throw new RuntimeException();
                        }        
    </xsl:template>

</xsl:stylesheet>

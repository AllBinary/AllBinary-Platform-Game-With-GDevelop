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

    <xsl:template name="eventsClassPropertyConditions" >
        <xsl:param name="layoutIndex" />
        <xsl:param name="totalRecursions" />
        <xsl:param name="conditionEventPosition" />
        <xsl:param name="externalActionModVarSceneAsString" />

        <xsl:for-each select="events" >
            <xsl:variable name="eventPosition" select="position()" />

            <xsl:call-template name="eventsClassPropertyConditions" >
                <xsl:with-param name="totalRecursions" >
                    <xsl:value-of select="number($totalRecursions) + 1" />
                </xsl:with-param>
                <xsl:with-param name="conditionEventPosition" >
                    <xsl:value-of select="$eventPosition" />
                </xsl:with-param>
                <xsl:with-param name="externalActionModVarSceneAsString" >
                    <xsl:value-of select="$externalActionModVarSceneAsString" />
                </xsl:with-param>
            </xsl:call-template>

            //Event nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> position=<xsl:value-of select="position()" /> totalRecursions=<xsl:value-of select="$totalRecursions" /> type=<xsl:value-of select="type" /> <xsl:if test="target" > target=<xsl:value-of select="target" /></xsl:if> disable=<xsl:value-of select="disabled" />
            <xsl:for-each select="comment" >
                /*Comment: <xsl:call-template name="string-replace-all" ><xsl:with-param name="text" ><xsl:value-of select="text()" /></xsl:with-param><xsl:with-param name="find" ><xsl:value-of select="'&#10;'" /></xsl:with-param><xsl:with-param name="replacementText" >&#10;                //         </xsl:with-param></xsl:call-template>*/
            </xsl:for-each>
            <xsl:for-each select="comment2" >
                <xsl:if test="string-length(text()) > 0" >
                    /*Comment 2: <xsl:value-of select="text()" />*/
                </xsl:if>
            </xsl:for-each>
            <xsl:for-each select="iterableVariableName" >
                //iterableVariableName: <xsl:value-of select="text()" />
            </xsl:for-each>
            <xsl:for-each select="valueIteratorVariableName" >
                //valueIteratorVariableName: <xsl:value-of select="text()" />
            </xsl:for-each>
            <xsl:for-each select="keyIteratorVariableName" >
                //keyIteratorVariableName <xsl:value-of select="text()" />
            </xsl:for-each>
            <xsl:for-each select="name" >
                //name <xsl:value-of select="text()" />
            </xsl:for-each>
            <xsl:for-each select="source" >
                <xsl:if test="string-length(text()) > 0" >
                    //source <xsl:value-of select="text()" />
                </xsl:if>
            </xsl:for-each>
            <xsl:for-each select="colorR" >
                //colorR <xsl:value-of select="text()" />
            </xsl:for-each>
            <xsl:for-each select="colorG" >
                //colorG <xsl:value-of select="text()" />
            </xsl:for-each>
            <xsl:for-each select="colorB" >
                //colorB <xsl:value-of select="text()" />
            </xsl:for-each>
            <xsl:for-each select="target" >
                //target <xsl:value-of select="text()" />
            </xsl:for-each>
            <xsl:if test="repeatExpression" >
                //repeatExpression=<xsl:value-of select="repeatExpression" />
            </xsl:if>

            <xsl:variable name="hasQualifyingParentConditions" ><xsl:for-each select="conditions" ><xsl:if test="type/value = 'DepartScene' or type/value = 'SceneJustBegins'" >found</xsl:if></xsl:for-each></xsl:variable>

            <xsl:for-each select="actions" >
                <xsl:variable name="typeValue" select="type/value" />
                <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                //Action nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="$typeValue" /> inverted=<xsl:value-of select="type/inverted" /> parameters=<xsl:value-of select="$parametersAsString" />
                <xsl:if test="$typeValue = 'TextObject::String'" >
                    //TextObject::String
                    <xsl:if test="preceding-sibling::actions[type/value/text() = 'Create']/parameters[2]/text() = parameters[1]/text()">
                    <xsl:variable name="name" ><xsl:for-each select="parameters" ><xsl:if test="position() = 1" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                    //public final BasicArrayList <xsl:value-of select="$name" />GDObjectList = new BasicArrayListD();
                    </xsl:if>
                </xsl:if>
                <xsl:if test="$typeValue = 'ModVarSceneTxt' and not(contains(parameters[1],'.')) and not(contains(parameters[1],'['))">
                    <xsl:if test="contains($hasQualifyingParentConditions, 'found')">
                    <xsl:variable name="name" ><xsl:for-each select="parameters" ><xsl:if test="position() = 1" ><xsl:value-of select="text()" /></xsl:if></xsl:for-each></xsl:variable>
                    //ModVarSceneTxt
                    <xsl:if test="not(ancestor::layouts/variables/name = $name or /game/layouts[name = current()/ancestor::externalEvents/associatedLayout]/variables/name = $name)">
                    public String <xsl:value-of select="$name" /> = StringUtil.getInstance().EMPTY_STRING;
                    </xsl:if>
                    </xsl:if>
                </xsl:if>
                
                <xsl:text>&#10;</xsl:text>
            </xsl:for-each>

            <xsl:for-each select="conditions" >
                <xsl:variable name="typeValue" select="type/value" />
                <xsl:variable name="parametersAsString0" ><xsl:for-each select="parameters" ><xsl:value-of select="text()" />,</xsl:for-each></xsl:variable>
                <xsl:variable name="parametersAsString" ><xsl:value-of select="translate(translate($parametersAsString0, '&#10;', ''), '\&#34;', '')" /></xsl:variable>
                <xsl:if test="$typeValue = 'Timer'" >
                    //Condition nodeId=<xsl:value-of select="generate-id()" /> - <xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> type=<xsl:value-of select="$typeValue" /> parameters=<xsl:value-of select="$parametersAsString" />
                    <xsl:if test="not(preceding::conditions[type/value = 'Timer' and parameters[3] = current()/parameters[3] and generate-id(ancestor::layouts[1]) = generate-id(current()/ancestor::layouts[1])])" >
                    public TimeDelayHelper <xsl:for-each select="parameters" ><xsl:if test="position() = 3" ><xsl:value-of select="translate(text(), '&quot;', '')" /></xsl:if></xsl:for-each>TimeDelayHelper = new TimeDelayHelper(<xsl:for-each select="parameters" ><xsl:if test="position() = 2" >(int) (1000 * <xsl:value-of select="text()" />)</xsl:if></xsl:for-each>);
                    </xsl:if>
                </xsl:if>
                <!-- Per-instance timers are held by GDInstructionState. -->
                <xsl:if test="$typeValue = 'MouseButtonReleased'" >
                    //GDNode - //MouseButtonReleased - eventListener
                    //public EventListenerInterface eventListenerInterface_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = ;
                    public GDNode mouseButtonReleasedGDNode_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = this.gdNodeUtil.NULL_GDNODE;
                </xsl:if>
                <xsl:if test="$typeValue = 'MouseButtonFromTextReleased'" >
                    //GDNode - //MouseButtonFromTextReleased - //MouseButtonReleased - eventListener
                    //public EventListenerInterface eventListenerInterface_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = ;
                    public GDNode mouseButtonFromTextReleasedGDNode_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = this.gdNodeUtil.NULL_GDNODE;
                </xsl:if>
                <xsl:if test="$typeValue = 'MouseButtonPressed'" >
                    //GDNode - //MouseButtonPressed - eventListener
                    //public EventListenerInterface eventListenerInterface_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = ;
                    public GDNode mouseButtonPressedGDNode_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = this.gdNodeUtil.NULL_GDNODE;
                </xsl:if>
                <xsl:if test="$typeValue = 'MouseButtonFromTextPressed'" >
                    //GDNode - //MouseButtonFromTextPressed - //MouseButtonPressed  - eventListener
                    //public EventListenerInterface eventListenerInterface_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = ;
                    public GDNode mouseButtonFromTextPressedGDNode_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = this.gdNodeUtil.NULL_GDNODE;
                </xsl:if>
                <xsl:if test="$typeValue = 'IsMouseWheelScrollingUp'" >
                    //GDNode - //IsMouseWheelScrollingUp  - eventListener
                    //public EventListenerInterface eventListenerInterface_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = ;
                    public GDNode mouseWheelScrollingUpGDNode_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = this.gdNodeUtil.NULL_GDNODE;
                </xsl:if>
                <xsl:if test="$typeValue = 'IsMouseWheelScrollingDown'" >
                    //GDNode - //IsMouseWheelScrollingDown  - eventListener
                    //public EventListenerInterface eventListenerInterface_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = ;
                    public GDNode mouseWheelScrollingDownGDNode_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = this.gdNodeUtil.NULL_GDNODE;
                </xsl:if>
                <xsl:if test="$typeValue = 'SourisBouton'" >
                    //GDNode - //MouseButton - //SourisBouton - eventListener
                    //public EventListenerInterface eventListenerInterface_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = ;
                    public GDNode mouseButtonGDNode_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = this.gdNodeUtil.NULL_GDNODE;
                </xsl:if>
                <xsl:if test="type/value = 'SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed'" >
                    //GDNode - //SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed - eventListener
                    //public EventListenerInterface eventListenerInterface_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = ;
                    public GDNode spriteMultitouchJoystickGDNode_<xsl:value-of select="number(substring(generate-id(), 2) - 65536)" /> = this.gdNodeUtil.NULL_GDNODE;
                </xsl:if>
            </xsl:for-each>

        </xsl:for-each>
    </xsl:template>

</xsl:stylesheet>

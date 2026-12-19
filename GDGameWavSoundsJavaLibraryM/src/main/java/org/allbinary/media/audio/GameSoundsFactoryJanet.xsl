<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts"><xsl:if test="position()-1 = <GD_CURRENT_INDEX>"><xsl:variable name="used" select=".//events/actions[type/value='PlaySound' or type/value='PlaySoundCanal' or type/value='PreloadSound' or type/value='PlaySoundOnChannel']/parameters[2]"/><xsl:text>#game
# Generated Code Do Not Modify
# package org.allbinary.media.audio

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CommonStrings/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
</xsl:text>
<xsl:for-each select="/game/resources/resources[file = $used and (contains(file, '.ogg') or contains(file, '.wav') or contains(file, '.mp3'))]">
  <xsl:variable name="fileName">
    <xsl:call-template name="after-lastIndexOf">
      <xsl:with-param name="string" select="file"/>
      <xsl:with-param name="char" select="'/'"/>
    </xsl:call-template>
  </xsl:variable>
  <xsl:variable name="camel">
    <xsl:call-template name="camelcase">
      <xsl:with-param name="text" select="translate(substring-before($fileName, '.'), '_', ' ')"/>
    </xsl:call-template>
  </xsl:variable>
  <xsl:variable name="sound" select="translate($camel, ' ', '')"/>
  <xsl:if test="$sound != 'Select' and $sound != 'Error'"><xsl:text>(defn- GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/gd/resource/GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound" "jm_getInstance" args))
</xsl:text></xsl:if></xsl:for-each><xsl:text>
#Layout name=</xsl:text><xsl:value-of select="name"/><xsl:text>
# Java class GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory" :jname "org.allbinary.media.audio.GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory" :f_logUtil nil :f_commonStrings nil :f_soundList nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_soundList (BasicArrayListD/jnew_0))
        (try
            (do
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_CONSTRUCTOR) this ((this :f_commonStrings) :f_CONSTRUCTOR))</xsl:text>
<xsl:for-each select="/game/resources/resources[file = $used and (contains(file, '.ogg') or contains(file, '.wav') or contains(file, '.mp3'))]">
  <xsl:variable name="fileName">
    <xsl:call-template name="after-lastIndexOf">
      <xsl:with-param name="string" select="file"/>
      <xsl:with-param name="char" select="'/'"/>
    </xsl:call-template>
  </xsl:variable>
  <xsl:variable name="camel">
    <xsl:call-template name="camelcase">
      <xsl:with-param name="text" select="translate(substring-before($fileName, '.'), '_', ' ')"/>
    </xsl:call-template>
  </xsl:variable>
  <xsl:variable name="sound" select="translate($camel, ' ', '')"/>
  <xsl:if test="$sound != 'Select' and $sound != 'Error'"><xsl:text>
            (JR/invoke (this :f_soundList) :jm_add (GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound/jm_getInstance))</xsl:text></xsl:if></xsl:for-each><xsl:text>)
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
    this))

(set jproto @{:java-type "GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory" :java-interfaces [] })


</xsl:text></xsl:if></xsl:for-each>
</xsl:template>
</xsl:stylesheet>

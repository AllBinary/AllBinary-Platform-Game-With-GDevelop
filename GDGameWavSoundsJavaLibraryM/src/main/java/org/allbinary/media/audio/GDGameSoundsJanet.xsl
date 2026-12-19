<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>#game
# Generated Code Do Not Modify
# package org.allbinary.media.audio

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicArrayListD/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ./BaseSoundsFactory :as BaseSoundsFactory)
(defn- SelectSound/jm_getInstance [&amp; args] (JR/call jfile "./SelectSound" "jm_getInstance" args))
(defn- ErrorSound/jm_getInstance [&amp; args] (JR/call jfile "./ErrorSound" "jm_getInstance" args))
</xsl:text><xsl:for-each select="layouts"><xsl:text>(defn- GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory" "jm_getInstance" args))
(defn- GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory" "jm_getInstance" args))
</xsl:text></xsl:for-each><xsl:text>
# Java class GDGameSounds
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)
(var jm_getSoundInterfaceArray nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGameSounds" :jname "org.allbinary.media.audio.GDGameSounds" :f_soundInterfaceArray nil} jproto))
    (JR/initReceiver this BaseSoundsFactory/jproto BaseSoundsFactory/jnew_0)
    (put this :f_soundInterfaceArray (array/new-filled 0 nil))
    this))

    
(set jm_init (fn jm_init [this]
        (var _index 0)
        (var _list (BasicArrayListD/jnew_0))
        (JR/invoke _list :jm_add (SelectSound/jm_getInstance))
        (JR/invoke _list :jm_add (ErrorSound/jm_getInstance))
</xsl:text><xsl:for-each select="layouts"><xsl:text>        (var _gd</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory (GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory/jm_getInstance))
        (JR/invoke _list :jm_addAllList (_gd</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory :f_soundList))
        (var _gd</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory (GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory/jm_getInstance))
        (JR/invoke _list :jm_addAllList (_gd</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory :f_soundList))
</xsl:text></xsl:for-each><xsl:text>        (var _size (JR/invoke _list :jm_size))
        (set (this :f_soundInterfaceArray) (array/new-filled _size nil))
        (do
            (var _index2 0)
            (while (&lt; _index2 _size)
                (do
            (set ((this :f_soundInterfaceArray) _index2) (JR/invoke _list :jm_get _index2)))
                (do (set _index2 (JR/i32 (+ _index2 1))))))))
    
(set jm_getSoundInterfaceArray (fn jm_getSoundInterfaceArray [this]
        (this :f_soundInterfaceArray)))

(set jproto (table/setproto @{:java-type "GDGameSounds" :java-interfaces [] :jm_init jm_init :jm_init_0 jm_init :jm_getSoundInterfaceArray jm_getSoundInterfaceArray :jm_getSoundInterfaceArray_0 jm_getSoundInterfaceArray} BaseSoundsFactory/jproto))


</xsl:text>
</xsl:template>
</xsl:stylesheet>

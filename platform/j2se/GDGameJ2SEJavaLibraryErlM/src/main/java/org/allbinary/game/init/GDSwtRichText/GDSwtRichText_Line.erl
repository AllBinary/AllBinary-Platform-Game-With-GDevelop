% Generated Code Do Not Modify
% package org.allbinary.game.init.GDSwtRichText
% import java.awt.BasicStroke
% import java.awt.Color
% import java.awt.Font
% import java.awt.Graphics2D
% import java.awt.RenderingHints
% import java.awt.Shape
% import java.awt.font.FontRenderContext
% import java.awt.font.LineBreakMeasurer
% import java.awt.font.TextAttribute
% import java.awt.font.TextLayout
% import java.awt.geom.AffineTransform
% import java.awt.image.BufferedImage
% import java.awt.image.DataBufferInt
% import java.text.AttributedString
% import java.util.ArrayList
% import java.util.Locale
% import java.util.Objects
% import java.util.WeakHashMap
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDRichText
% import org.allbinary.game.init.GDSwtRichText

-module('GDSwtRichText_Line').
-allbinary_package('org.allbinary.game.init.GDSwtRichText').
-allbinary_java_name('Line').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, layout, undefined),
    allbinary_java:init_field(This, start, 0),
    allbinary_java:init_field(This, baseline, 0),
    ok.

'$fields'() -> [layout, start, baseline].


new(Layout, Start, Baseline) when is_integer(Start), is_integer(Baseline) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Layout, Start, Baseline),
    This.

'$init'(This, Layout, Start, Baseline) when is_integer(Start), is_integer(Baseline) ->
    init_fields(This),
        allbinary_java:rput({This, layout}, Layout),
        erlang:put({This, start}, Start),
        erlang:put({This, baseline}, Baseline).


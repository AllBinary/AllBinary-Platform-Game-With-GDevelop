# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify

package org::allbinary::game::layout::GDConfig;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layout::GDConfig'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{fingerControls} = 0 unless exists $self->{fingerControls};
    $self->{exactText} = 0 unless exists $self->{exactText};
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layout::GDConfig::instance;
}


sub getScale {
    my ($self) = @_;
        if (($java::lang::Object::jloaded{'org::allbinary::AndroidUtil'} // java::lang::Object::jload('org::allbinary::AndroidUtil'))->isAndroid()) {
            return 0.75;
        } else {
            return 1.0;
        }
}


sub getScale2 {
    my ($self) = @_;
        if (($java::lang::Object::jloaded{'org::allbinary::AndroidUtil'} // java::lang::Object::jload('org::allbinary::AndroidUtil'))->isAndroid()) {
            return 0.75;
        } else {
            return 2.0;
        }
}


sub getInverseScale {
    my ($self) = @_;
        if (($java::lang::Object::jloaded{'org::allbinary::AndroidUtil'} // java::lang::Object::jload('org::allbinary::AndroidUtil'))->isAndroid()) {
            return 1.0;
        } else {
            return 0.75;
        }
}


sub getScaleHack {
    my ($self) = @_;
        if (($org::allbinary::game::layer::SWTUtil::isSWT // java::lang::Object::jstatic('org::allbinary::game::layer::SWTUtil', 'isSWT')) || ($java::lang::Object::jloaded{'org::allbinary::AndroidUtil'} // java::lang::Object::jload('org::allbinary::AndroidUtil'))->isAndroid()) {
            return 2;
        } else {
            return 3;
        }
}


sub getFontScale {
    my ($self, $fontSize) = @_;
        if (($java::lang::Object::jloaded{'org::allbinary::AndroidUtil'} // java::lang::Object::jload('org::allbinary::AndroidUtil'))->isAndroid()) {
            return $fontSize;
        } else {
            return $fontSize / 2.0;
        }
}


sub getGameScale {
    my ($self, $androidScale, $htmlScale, $j2seScale) = @_;
        if (($java::lang::Object::jloaded{'org::allbinary::AndroidUtil'} // java::lang::Object::jload('org::allbinary::AndroidUtil'))->isAndroid()) {
            return $androidScale;
        } else {
            if (($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isHTML()) {
                return $htmlScale;
            } else {
                return $j2seScale;
            }
        }
}


sub setFingerControls {
    my ($self, $fingerControls) = @_;
        $self->{fingerControls} = $fingerControls;
}


sub isFingerControls {
    my ($self) = @_;
        return $self->{fingerControls};
}


sub setExactText {
    my ($self, $exactText) = @_;
        $self->{exactText} = $exactText;
}


sub getTextScale {
    my ($self, $layoutScale) = @_;
        return ($self->{exactText} ? 1.0 : $self->getScaleThreed($layoutScale));
}


sub getScaleThreed {
    my ($self, $layoutScale) = @_;
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        my $openGLFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance();
        my $isThreed = 0;
        if ($features->isFeature($openGLFeatureFactory->{OPENGL_2D_AND_3D}) || $features->isFeature($openGLFeatureFactory->{OPENGL_3D})) {
            $isThreed = 1;
        }
        if (($java::lang::Object::jloaded{'org::allbinary::AndroidUtil'} // java::lang::Object::jload('org::allbinary::AndroidUtil'))->isAndroid() && $isThreed) {
            return $layoutScale;
        } else {
            return 1.0;
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
use org::allbinary::game::layer::SWTUtil ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();

1;


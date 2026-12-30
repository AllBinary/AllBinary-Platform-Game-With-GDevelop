#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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

package org::allbinary::animation::image::GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::image::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory';



sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new("Early OpenGL Image Animations");
        # super(...) made $self above
    return $self;
}


# throws Exception
sub init {
    my ($self, $level) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::init');
        $self->SUPER::initImageCache(($java::lang::Object::jloaded{'org::allbinary::image::opengles::OpenGLImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::opengles::OpenGLImageCacheFactory'))->getInstance(), $level);
}


sub isFeature {
    my ($self) = @_;
    return $self->SUPER::isFeature(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isFeature');
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        if ($features->isFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GraphicsFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GraphicsFeatureFactory'))->getInstance()->{IMAGE_GRAPHICS}) && $features->isFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GraphicsFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GraphicsFeatureFactory'))->getInstance()->{IMAGE_TO_ARRAY_GRAPHICS}) && $features->isDefault(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance()->{OPENGL})) {
            return 1;
        } else {
            return 0;
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::image::opengles::OpenGLImageCacheFactory ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::GraphicsFeatureFactory ();
use org::allbinary::animation::image::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ();

1;


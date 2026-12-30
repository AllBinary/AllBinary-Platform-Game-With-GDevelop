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

package org::allbinary::game::init::GDGameJ2MEAnimationInterfaceFactoryResourceInitialization;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::resource::ResourceInitialization';



sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


# throws Exception
sub init {
    my ($self) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::init');
        ($java::lang::Object::jloaded{'org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'))->getInstance()->add(($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory'))->createFactory());
        ($java::lang::Object::jloaded{'org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'))->getInstance()->add(($java::lang::Object::jloaded{'org::allbinary::animation::image::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::image::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory'))->new(($org::allbinary::animation::image::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::DEFAULT_EARLY_IMAGE_ANIMATIONS // java::lang::Object::jstatic('org::allbinary::animation::image::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory', 'DEFAULT_EARLY_IMAGE_ANIMATIONS'))));
        ($java::lang::Object::jloaded{'org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'))->getInstance()->add(($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory'))->new());
        ($java::lang::Object::jloaded{'org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'))->getInstance()->add(($java::lang::Object::jloaded{'org::allbinary::animation::image::GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::image::GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory'))->new());
}

use java::lang::Object ();
# lazy: use org::allbinary::animation::image::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory ();
# lazy: use org::allbinary::animation::image::GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory ();
# lazy: use org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory ();
use org::allbinary::animation::image::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ();
use org::allbinary::game::resource::ResourceInitialization ();
# lazy: use org::allbinary::input::motion::button::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory ();
# lazy: use org::allbinary::input::motion::button::TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory ();

1;


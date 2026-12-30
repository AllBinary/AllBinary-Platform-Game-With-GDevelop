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

package org::allbinary::game::layer::GDGameLayerFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{behaviorList} = undef unless exists $self->{behaviorList};
    $self->{groupInterface} = undef unless exists $self->{groupInterface};
    $self->{animationInterfaceFactoryInterfaceArray} = undef unless exists $self->{animationInterfaceFactoryInterfaceArray};
    $self->{proceduralAnimationInterfaceFactoryInterfaceArray} = undef unless exists $self->{proceduralAnimationInterfaceFactoryInterfaceArray};
    $self->{layerInfo} = undef unless exists $self->{layerInfo};
    $self->{rectangleArrayOfArrays} = undef unless exists $self->{rectangleArrayOfArrays};
    $self->{animationBehaviorFactory} = undef unless exists $self->{animationBehaviorFactory};
    $self->{gameLayerList} = undef unless exists $self->{gameLayerList};
    $self->{gameLayerDestroyedList} = undef unless exists $self->{gameLayerDestroyedList};
    $self->{resetAnimationBehavior} = 0 unless exists $self->{resetAnimationBehavior};
}


sub new {
    my ($class, $gameLayerList, $gameLayerDestroyedList, $groupInterface, $behaviorList, $animationInterfaceFactoryInterfaceArray, $proceduralAnimationInterfaceFactoryInterfaceArray, $layerInfo, $rectangleArrayOfArrays, $animationBehaviorFactory, $resetAnimationBehavior) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{groupInterface} = $groupInterface;
        $self->{behaviorList} = $behaviorList;
        $self->{animationInterfaceFactoryInterfaceArray} = $animationInterfaceFactoryInterfaceArray;
        $self->{proceduralAnimationInterfaceFactoryInterfaceArray} = $proceduralAnimationInterfaceFactoryInterfaceArray;
        $self->{layerInfo} = $layerInfo;
        $self->{rectangleArrayOfArrays} = $rectangleArrayOfArrays;
        $self->{animationBehaviorFactory} = $animationBehaviorFactory;
        $self->{gameLayerList} = $gameLayerList;
        $self->{gameLayerDestroyedList} = $gameLayerDestroyedList;
        $self->{resetAnimationBehavior} = $resetAnimationBehavior;
    return $self;
}


# throws Exception
sub create {
    my ($self, $layoutIndex, $name, $gdObject, $scaleX, $scaleY, $collidableBehavior) = @_;
        if (!((index($name, $gdObject->{name}) == 0))) {
            my $animationName = (scalar(@{$self->{animationInterfaceFactoryInterfaceArray}}) > 0 ? java::lang::Object::jstring($self->{animationInterfaceFactoryInterfaceArray}->[0]) : "empty");
            $self->{logUtil}->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($name)->append(" GDObject name: ")->append($gdObject->{name})->append(" animationInterfaceFactoryInterfaceArray size: ")->appendint(scalar(@{$self->{animationInterfaceFactoryInterfaceArray}}))->append(" animationInterfaceFactoryInterfaceArray[0]: ")->append($animationName)), $self, "create", java::lang::Throwable::jnew('java::lang::Exception'));
        }
        my $rectangle = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))->new(($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->{ZERO_ZERO}, java::lang::Object::jd2i(($self->{layerInfo}->getWidth() * $scaleX)), java::lang::Object::jd2i(($self->{layerInfo}->getHeight() * $scaleY)));
        $gdObject->updateScale($scaleX, $scaleY);
        my $gameLayer = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDGameLayer'} // java::lang::Object::jload('org::allbinary::game::layer::GDGameLayer'))->new(($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))->getFactoryInstance()->getInstance(0), do { my $jc = $self->{gameLayerList}; $jc }, do { my $jc = $self->{gameLayerDestroyedList}; $jc }, do { my $jc = $self->{behaviorList}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::physics::velocity::VelocityProperties'} // java::lang::Object::jload('org::allbinary::game::physics::velocity::VelocityProperties'))->new(9600, 9600), ($org::allbinary::game::multiplayer::layer::RemoteInfo::REMOTE_INFO // java::lang::Object::jstatic('org::allbinary::game::multiplayer::layer::RemoteInfo', 'REMOTE_INFO')), do { my $jc = $self->{groupInterface}; $jc }, $name, do { my $jc = $self->{animationInterfaceFactoryInterfaceArray}; $jc }, do { my $jc = $self->{proceduralAnimationInterfaceFactoryInterfaceArray}; $jc }, $rectangle, do { my $jc = $self->{rectangleArrayOfArrays}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::view::ViewPosition'} // java::lang::Object::jload('org::allbinary::view::ViewPosition'))->getInstanceD(), $gdObject, $self->{animationBehaviorFactory}->create(), $self->{resetAnimationBehavior});
        return $gameLayer;
}

use java::lang::Object ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::BasicAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::NullAnimationFactory ();
# lazy: use org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::layer::special::GDConditionWithGroupActions ();
use org::allbinary::game::multiplayer::layer::RemoteInfo ();
# lazy: use org::allbinary::game::physics::velocity::VelocityProperties ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::view::ViewPosition ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();

1;


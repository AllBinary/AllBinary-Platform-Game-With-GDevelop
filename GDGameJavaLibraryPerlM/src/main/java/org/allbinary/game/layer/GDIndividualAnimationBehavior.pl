# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::game::layer::GDIndividualAnimationBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use Scalar::Util ();
use parent -norequire,'org::allbinary::game::layer::GDAnimationBehaviorBase';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::GDIndividualAnimationBehavior'->new() };

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::GDIndividualAnimationBehavior::instance;
}


sub hasAnimationEnded {
    my ($class, $current) = @_;
        if (!($current->isLastFrame()) || !(((Scalar::Util::blessed($current->getAnimationBehavior()) && $current->getAnimationBehavior()->isa('org::allbinary::animation::IndexedAnimationBehavior'))))) {
            return 0;
        }
        my $behavior = $current->getAnimationBehavior();
        return $behavior->{loopTotal} >= 0 && $behavior->{elapsedTime} >= $behavior->{frameDelayTime};
}


sub animate {
    my ($self, $gdObject, $initIndexedAnimationInterfaceArray, $timeDelta) = @_;
    return $self->SUPER::animate(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layout::GDObject'))) && __PACKAGE__->can('SUPER::animate');
        try {
            if ($timeDelta <= 0 || $gdObject->{timeScale} == 0.0) {
                return;
            }
            my $indexedAnimation = $initIndexedAnimationInterfaceArray->[$gdObject->{animation}];
            my $expected = $gdObject->animationFrameCount();
            if ($expected > 0 && $expected != $indexedAnimation->getSize()) {
                return;
            }
            my $timing = $indexedAnimation->getAnimationBehavior();
            my $forward = $gdObject->{timeScale} > 0.0;
            my $looping = $timing->{loopTotal} < 0;
            my $delay = $timing->{frameDelayTime};
            my $scaledDelta = java::lang::Object::jround_long($timeDelta * abs($gdObject->{timeScale}));
            my $elapsed = do { use integer; List::Util::min($timing->{elapsedTime}, do { use integer; 9223372036854775807 - $scaledDelta }) + $scaledDelta };
            my $steps = ($delay > 0 ? do { use integer; $elapsed / $delay } : 1);
            $timing->{elapsedTime} = ($delay > 0 ? do { use integer; $elapsed % $delay } : 0);
            my $size = $indexedAnimation->getSize();
            if ($looping && $size > 0) {
                $steps = do { use integer; $steps % ($size) };
            } else {
                $steps = List::Util::min($steps, List::Util::max(1, $size));
            }
            while ($steps > 0) {
                if (!($looping) && $forward && $indexedAnimation->isLastFrame()) {
                    $timing->{elapsedTime} = $delay;
                    last;
                }
                if ($forward) {
                    $indexedAnimation->nextFrame();
                } else {
                    $indexedAnimation->previousFrame();
                }
                $steps = do { use integer; $steps - 1 };
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, "animate", $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::animation::IndexedAnimation ();
# lazy: use org::allbinary::animation::IndexedAnimationBehavior ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::game::layer::GDAnimationBehaviorBase ();

1;


# Generated Code Do Not Modify

package GDGameMIDlet;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::GDGameMIDlet','org::microemu::app::MidletJOGLInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{DEVICE_ID} = 0;
    $self->{motionRecognizer} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::AllMotionRecognizer'} // java::lang::Object::jload('org::allbinary::input::motion::AllMotionRecognizer'))->new();
    {; # Java instance initializer
    }
    {; # Java instance initializer
    }
    $self->{dragged} = 0;
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'DEVICE_ID', 'dragged'} = (0, 0); my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::GDGameClientInformationInterfaceFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::GDGameClientInformationInterfaceFactory'))->getFactoryInstance());
    _init_fields($self);
        # super(...) made $self above
        ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameSoftwareInfo'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameSoftwareInfo'))->setTempClientInformation(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::GDGameClientInformationInterfaceFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::GDGameClientInformationInterfaceFactory'))->getFactoryInstance()->getInstance());
        my $motionGesturesHandler = $self->{motionRecognizer}->getMotionGestureRecognizer()->getMotionGesturesHandler();
        $motionGesturesHandler->addListenerInterface(($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::GameMotionGestureListener'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::GameMotionGestureListener'))->new(($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::MotionGestureReceiveInterfaceFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::MotionGestureReceiveInterfaceFactory'))->getInstance()));
        $motionGesturesHandler->addListenerInterface(($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::GDGameMotionGestureListener'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::GDGameMotionGestureListener'))->new());
        ($java::lang::Object::jloaded{'org::allbinary::game::init::DefaultGameInitializationListener'} // java::lang::Object::jload('org::allbinary::game::init::DefaultGameInitializationListener'))->new();
    return $self;
}


sub init {
    my ($self) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::init');
        try {
            my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
            $logUtil->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{INIT});
            ($java::lang::Object::jloaded{'org::allbinary::data::resource::ResourceUtil'} // java::lang::Object::jload('org::allbinary::data::resource::ResourceUtil'))->getInstance()->setClassLoader(ref($self)->getClassLoader());
            my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
            my $gameFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureFactory'))->getInstance();
            my $inputFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::InputFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::InputFeatureFactory'))->getInstance();
            my $graphicsFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GraphicsFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GraphicsFeatureFactory'))->getInstance();
            my $sensorFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::SensorFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::SensorFeatureFactory'))->getInstance();
            $features->removeDefault($sensorFeatureFactory->{ORIENTATION_SENSORS});
            $features->addDefault($sensorFeatureFactory->{NO_ORIENTATION});
            $features->addDefault($graphicsFeatureFactory->{IMAGE_GRAPHICS});
            $features->addDefault($graphicsFeatureFactory->{SPRITE_FULL_GRAPHICS});
            $features->addDefault($gameFeatureFactory->{HEALTH_BARS});
            $features->addDefault($gameFeatureFactory->{DAMAGE_FLOATERS});
            $features->addDefault($gameFeatureFactory->{DROPPED_ITEMS});
            $features->addDefault($gameFeatureFactory->{SOUND});
            $features->addDefault($inputFeatureFactory->{MULTI_KEY_PRESS});
            $features->addDefault($inputFeatureFactory->{REMOVE_DUPLICATE_KEY_PRESSES});
            my $gameConfigurationCentral = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationCentral'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationCentral'))->getInstance();
            my $smallIntegerSingletonFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
            $gameConfigurationCentral->{VIBRATION}->setDefaultValue($smallIntegerSingletonFactory->getAt(0));
            $gameConfigurationCentral->{VIBRATION}->setDefault();
            $gameConfigurationCentral->{SPEED_CHALLENGE_LEVEL}->setDefaultValue($smallIntegerSingletonFactory->getAt(4));
            $gameConfigurationCentral->{SPEED_CHALLENGE_LEVEL}->setDefault();
            $gameConfigurationCentral->{SPEED}->setDefaultValue($smallIntegerSingletonFactory->getAt(9));
            $gameConfigurationCentral->{SPEED}->setDefault();
            $gameConfigurationCentral->{PLAYER_INPUT_WAIT}->setDefaultValue($smallIntegerSingletonFactory->getAt(0));
            $gameConfigurationCentral->{PLAYER_INPUT_WAIT}->setDefault();
            $gameConfigurationCentral->{SCALE}->setDefaultValue($smallIntegerSingletonFactory->getAt(3));
            $gameConfigurationCentral->{SCALE}->setDefault();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
}


sub stopAll {
    my ($self) = @_;
    return $self->SUPER::stopAll(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::stopAll');
        try {
            ($java::lang::Object::jloaded{'org::allbinary::media::audio::Sounds'} // java::lang::Object::jload('org::allbinary::media::audio::Sounds'))->new(($java::lang::Object::jloaded{'org::allbinary::media::audio::EarlySoundsFactory'} // java::lang::Object::jload('org::allbinary::media::audio::EarlySoundsFactory'))->getInstance())->stopAll();
            ($java::lang::Object::jloaded{'org::allbinary::media::audio::Sounds'} // java::lang::Object::jload('org::allbinary::media::audio::Sounds'))->new(($java::lang::Object::jloaded{'org::allbinary::media::audio::GDGameSoundsFactory'} // java::lang::Object::jload('org::allbinary::media::audio::GDGameSoundsFactory'))->getInstance())->stopAll();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "stopAll", $e);
            } else { die $jexception; }}
}


sub mouseClicked {
    my ($self, $x, $y, $button) = @_;
    return $self->SUPER::mouseClicked(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::mouseClicked');
}


sub mousePressed {
    my ($self, $x, $y, $button) = @_;
    return $self->SUPER::mousePressed(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::mousePressed');
        try {
            $self->{motionRecognizer}->processStartMotionEvent($x, $y, $self->{DEVICE_ID}, $button);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "mousePressed", $e);
            } else { die $jexception; }}
}


sub mouseReleased {
    my ($self, $x, $y, $button) = @_;
    return $self->SUPER::mouseReleased(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::mouseReleased');
        try {
            $self->{dragged} = 0;
            $self->{motionRecognizer}->processEndMotionEvent($x, $y, $self->{DEVICE_ID}, $button);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "mouseReleased", $e);
            } else { die $jexception; }}
}


sub mouseMoved {
    my ($self, $x, $y, $button) = @_;
    return $self->SUPER::mouseMoved(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::mouseMoved');
        try {
            if ($self->{dragged}) {
                $self->{motionRecognizer}->processDraggedMotionEvent($x, $y, $self->{DEVICE_ID}, $button);
            } else {
                $self->{motionRecognizer}->processMovedMotionEvent($x, $y, $self->{DEVICE_ID}, $button);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "mouseMoved", $e);
            } else { die $jexception; }}
}


sub mouseDragged {
    my ($self, $x, $y, $button) = @_;
    return $self->SUPER::mouseDragged(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::mouseDragged');
        try {
            $self->{dragged} = 1;
            $self->{motionRecognizer}->processDraggedMotionEvent($x, $y, $self->{DEVICE_ID}, $button);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "mouseDragged", $e);
            } else { die $jexception; }}
}


sub mouseWheelMoved {
    my ($self, $x, $y, $button) = @_;
    return $self->SUPER::mouseWheelMoved(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::mouseWheelMoved');
        try {
            $self->{motionRecognizer}->processScrolledMotionEvent($x, $y, $self->{DEVICE_ID}, $button);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "mouseWheelMoved", $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::data::resource::ResourceUtil ();
# lazy: use org::allbinary::game::canvas::GDGameSoftwareInfo ();
# lazy: use org::allbinary::game::configuration::GameConfigurationCentral ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureFactory ();
# lazy: use org::allbinary::game::configuration::feature::GraphicsFeatureFactory ();
# lazy: use org::allbinary::game::configuration::feature::InputFeatureFactory ();
# lazy: use org::allbinary::game::configuration::feature::SensorFeatureFactory ();
# lazy: use org::allbinary::input::motion::AllMotionRecognizer ();
# lazy: use org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler ();
# lazy: use org::allbinary::input::motion::gesture::observer::GDGameMotionGestureListener ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureReceiveInterfaceFactory ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::media::audio::EarlySoundsFactory ();
# lazy: use org::allbinary::media::audio::Sounds ();
# lazy: use org::allbinary::game::init::DefaultGameInitializationListener ();
# lazy: use org::allbinary::input::motion::gesture::observer::GameMotionGestureListener ();
# lazy: use org::allbinary::logic::system::security::licensing::GDGameClientInformationInterfaceFactory ();
# lazy: use org::allbinary::media::audio::GDGameSoundsFactory ();
use org::microemu::app::MidletJOGLInterface ();
use org::allbinary::game::GDGameMIDlet ();

1;


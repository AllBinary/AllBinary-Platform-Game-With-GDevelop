# Generated Code Do Not Modify

package org::allbinary::game::init::GDSwtScreenshot;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layout::GDScreenshot';


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


# throws Exception
sub save {
    my ($self, $filename) = @_;
    return $self->SUPER::save(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::save');
        my $target = 'java::nio::file::Paths'->get($filename)->toAbsolutePath()->normalize();
        my $display = ($java::lang::Object::jloaded{'org::eclipse::swt::widgets::Display'} // java::lang::Object::jload('org::eclipse::swt::widgets::Display'))->getDefault();
        my $loader = ($java::lang::Object::jloaded{'org::eclipse::swt::graphics::ImageLoader'} // java::lang::Object::jload('org::eclipse::swt::graphics::ImageLoader'))->new();
        $display->syncExec(do {
            package org::allbinary::game::init::GDSwtScreenshot::AnonymousN66096 { our @ISA = ('java::lang::Object');
            

            sub run {
                my ($self) = @_;
                my $device = ($java::lang::Object::jloaded{'org::microemu::device::DeviceFactory'} // java::lang::Object::jload('org::microemu::device::DeviceFactory'))->getDevice()->getDeviceDisplay();
                my $frame = $device->getDisplayImage();
                if (!defined($frame) || $frame->{image}->isDisposed()) {
                    die java::lang::Throwable::jnew('java::lang::IllegalStateException', "No game frame available");
                }
                $self->{jcaptures}->{loader}->{data} = [$frame->{image}->getImageData()];
            }
            }
            my $anonymous = 'org::allbinary::game::init::GDSwtScreenshot::AnonymousN66096'->can('new') ? 'org::allbinary::game::init::GDSwtScreenshot::AnonymousN66096'->new() : bless({}, 'org::allbinary::game::init::GDSwtScreenshot::AnonymousN66096'); $anonymous->{jcaptures}->{loader} = $loader; $anonymous
        });
        'java::nio::file::Files'->createDirectories($target->getParent());
        $loader->save(java::lang::Object::jstring($target), ($org::eclipse::swt::SWT::IMAGE_PNG // java::lang::Object::jstatic('org::eclipse::swt::SWT', 'IMAGE_PNG')));
}

use java::lang::Object ();
# use java::nio::file::Files ();
# use java::nio::file::Path ();
# use java::nio::file::Paths ();
use org::allbinary::game::layout::GDScreenshot ();
BEGIN { require org::eclipse::swt::SWT if grep { !ref($_) && -f "$_/org/eclipse/swt/SWT.pm" } @INC; }
# lazy: use org::eclipse::swt::graphics::ImageData ();
# lazy: use org::eclipse::swt::graphics::ImageLoader ();
# lazy: use org::eclipse::swt::widgets::Display ();
# lazy: use org::microemu::device::DeviceFactory ();
# lazy: use org::microemu::device::swt::SwtDeviceDisplay ();
# lazy: use org::microemu::device::swt::SwtMutableImage ();

1;


use lib '.'; # Perl looks at current folder (allows Parent to be read)
use strict; 
use warnings;

package Student {
    use parent 'Person'; #inherits person class (a student is a person)

    sub new {
        #Person.pm inherited attributes
        my ($class, %args) = @_;
        my $self = $class->SUPER::new(%args); # uses super to transfer the "person" module's attributes to this class

        #Student.pm specific attributes
        $self->{school} = $args{school} // 'Unknown';
        $self->{major} = $args{major} // 'Undecided';

        return $self;
    }

    sub stringify {
        my ($self) = @_;
        return $self->SUPER::stringify() . sprintf(" majoring in %s at %s.", $self->{major}, $self->{school}); 
    }

    #accessors
    sub get_school {
        my ($self) = @_;
        return $self->{school};
    }

    sub set_school {
        my ($self, $s) = @_;
        $self->{school} = $s;
    }

    sub get_major {
        my ($self) = @_;
        return $self->{major};
    }

    sub set_major {
        my ($self, $m) = @_;
        $self->{major} = $m;
    }
}

# end your class file with 1, to designate it as "true". 
1;
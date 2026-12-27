## -*- texinfo -*-
## @deftypefn {} {@var{litres} =} pot_volume (@var{top_cm}, @var{bottom_cm}, @var{height_cm})
## Volume of a tapered pot in litres.
##
## The pot is taken as a truncated cone.  All sizes are inside sizes in
## centimetres.
##
## @example
## @group
## pot_volume (30, 20, 28)
##     @result{} 13.928
## @end group
## @end example
## @end deftypefn

function litres = pot_volume (top_cm, bottom_cm, height_cm)

  if (nargin < 3)
    print_usage ();
  endif
  check_num (top_cm, "top_cm", 0, Inf, true);
  check_num (bottom_cm, "bottom_cm", 0, Inf, true);
  check_num (height_cm, "height_cm", 0, Inf, true);
  a = top_cm / 2;
  b = bottom_cm / 2;
  litres = pi * height_cm / 3 .* (a .^ 2 + a .* b + b .^ 2) / 1000;

endfunction

%!assert (pot_volume (20, 20, 10), pi, 1e-9)
%!assert (pot_volume (30, 20, 28), 13.9277, 1e-3)
%!error <height_cm is out of range> pot_volume (30, 20, Inf)

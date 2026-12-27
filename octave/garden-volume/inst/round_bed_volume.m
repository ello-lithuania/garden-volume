## -*- texinfo -*-
## @deftypefn {} {@var{litres} =} round_bed_volume (@var{diameter_m}, @var{depth_cm})
## Volume of a round bed in litres.
##
## @var{diameter_m} is the inside diameter in metres, @var{depth_cm} is the fill
## depth in centimetres.
##
## @example
## @group
## round_bed_volume (1, 20)
##     @result{} 157.08
## @end group
## @end example
## @end deftypefn

function litres = round_bed_volume (diameter_m, depth_cm)

  if (nargin < 2)
    print_usage ();
  endif
  check_num (diameter_m, "diameter_m", 0, Inf, true);
  check_num (depth_cm, "depth_cm", 0, Inf, true);
  litres = pi * (diameter_m / 2) .^ 2 .* depth_cm * 10;

endfunction

%!assert (round_bed_volume (1, 20), 50 * pi, 1e-9)
%!error <diameter_m is out of range> round_bed_volume (-1, 20)

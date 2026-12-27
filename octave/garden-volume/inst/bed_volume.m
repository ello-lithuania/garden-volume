## -*- texinfo -*-
## @deftypefn {} {@var{litres} =} bed_volume (@var{length_m}, @var{width_m}, @var{depth_cm})
## Volume of a rectangular bed in litres.
##
## Length and width are inside sizes in metres, @var{depth_cm} is the fill depth
## in centimetres.
##
## @example
## @group
## bed_volume (2.4, 1.2, 30)
##     @result{} 864.00
## @end group
## @end example
## @end deftypefn

function litres = bed_volume (length_m, width_m, depth_cm)

  if (nargin < 3)
    print_usage ();
  endif
  check_num (length_m, "length_m", 0, Inf, true);
  check_num (width_m, "width_m", 0, Inf, true);
  check_num (depth_cm, "depth_cm", 0, Inf, true);
  litres = length_m .* width_m .* depth_cm * 10;

endfunction

%!assert (bed_volume (2.4, 1.2, 30), 864, 1e-9)
%!assert (bed_volume ([1 2], 1, 10), [100 200], 1e-9)
%!error <depth_cm is out of range> bed_volume (1, 1, 0)
%!error <Invalid call> bed_volume (1, 1)

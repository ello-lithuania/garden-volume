## -*- texinfo -*-
## @deftypefn {} {@var{square_m} =} area_covered (@var{litres}, @var{depth_cm})
## Area in square metres that an amount covers at a given depth.
##
## @var{litres} is the amount of soil or mulch, @var{depth_cm} the thickness of
## the layer in centimetres.
##
## @example
## @group
## area_covered (100, 5)
##     @result{} 2
## @end group
## @end example
## @end deftypefn

function square_m = area_covered (litres, depth_cm)

  if (nargin < 2)
    print_usage ();
  endif
  check_num (litres, "litres", 0, Inf, true);
  check_num (depth_cm, "depth_cm", 0, Inf, true);
  square_m = litres ./ (depth_cm * 10);

endfunction

%!assert (area_covered (100, 5), 2, 1e-12)

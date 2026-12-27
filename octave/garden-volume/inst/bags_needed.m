## -*- texinfo -*-
## @deftypefn {} {@var{bags} =} bags_needed (@var{litres}, @var{bag_litres})
## Number of whole bags to buy.
##
## @var{bag_litres} is the volume printed on one bag.
##
## @example
## @group
## bags_needed (864, 50)
##     @result{} 18
## @end group
## @end example
## @end deftypefn

function bags = bags_needed (litres, bag_litres)

  if (nargin < 2)
    print_usage ();
  endif
  check_num (litres, "litres", 0, Inf, true);
  check_num (bag_litres, "bag_litres", 0, Inf, true);
  ## Rounding first keeps 0.3 / 0.1 from asking for a fourth bag.
  bags = ceil (round (litres ./ bag_litres * 1e9) / 1e9);

endfunction

%!assert (bags_needed (864, 50), 18)
%!assert (bags_needed (0.3, 0.1), 3)
%!assert (bags_needed ([100 101], 50), [2 3])
%!error <bag_litres is out of range> bags_needed (10, 0)

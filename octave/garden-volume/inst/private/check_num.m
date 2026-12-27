## Stop with a clear message when X is not numeric or is outside [LOW, HIGH].
function check_num (x, name, low, high, open)
  if (! isnumeric (x) || ! isreal (x) || any (! isfinite (x(:)))
      || any (x(:) < low) || any (x(:) > high) || (open && any (x(:) == low)))
    error ("%s is out of range", name);
  endif
endfunction

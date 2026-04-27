clc;
clear;

function y = fu(x)
    y = 0.3*(cos(x))^2 - log(x) + 2;
endfunction

x0 = 7.6;
[x_root, f_root, info] = fsolve(x0, fu);
printf("fsolve result:\n");
printf("Root x* = %.8f\n", x_root);
printf("Value f(x*) = %.2e\n", f_root);
printf("Info flag = %d (1 – solution found)\n", info(1));


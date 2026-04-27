clc;
clear;
eps = 1e-6;                     // заданная точность

// Определение функции и её производной
function y = fu(x),y = 0.3*(cos(x))^2 - log(x) + 2;
endfunction
function y = dfu(x), y = -0.6*cos(x)*sin(x) - 1/x;   // аналитическая производная
endfunction

// Начальное приближение
x0 = 7.6;
x_prev = x0;
iter = 0;
printf("Method of Newton (eps = %g)\n", eps);
printf("iter  x_prev            f_val       df_val           delta\n");
printf("----------------------------------------------------\n");

while %t
    f_val = fu(x_prev);
    df_val = dfu(x_prev);
    x_next = x_prev - f_val / df_val;
    iter = iter + 1;
    delta = abs(x_next - x_prev);
    printf("%3d  %12.8f  %12.3f  %12.3f  %12.3f\n", iter, x_prev, f_val, df_val, delta);
    if delta < eps then
        break;
    end
    x_prev = x_next;
end

printf("----------------------------------------------------\n");
printf("Number of iterations: %d\n", iter);


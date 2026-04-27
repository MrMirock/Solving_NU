clc;                       
clear;                      
eps = 1e-6;

function y = fu(x),y = 0.3*(cos(x))^2 - log(x) + 2;
endfunction

a = 7;
b = 8;
// ѕровер€ем, что на концах действительно разные знаки (необходимо дл€ метода)
if fu(a)*fu(b) >= 0 then
    error("The function must have different signs at the ends of the segment!");
end

x_prev = a;
x_curr = b;
iter = 1;

printf("Secant method (eps = %g)\n", eps);
printf("----------------------------------------------------\n");
printf("  k      x_k          f(x_k)       |x_k-x_{k-1}|\n");
printf("----------------------------------------------------\n");
printf("%3d  %12.8f  %12.3f      (start)\n", 0, x_prev, fu(x_prev));
printf("%3d  %12.8f  %12.3f      (start)\n", 1, x_curr, fu(x_curr));


while %t
    f_prev = fu(x_prev);
    f_curr = fu(x_curr);
    // ‘ормула метода хорд (секущих):
    x_next = x_curr - f_curr * (x_curr - x_prev) / (f_curr - f_prev);
    iter = iter + 1;
    delta = abs(x_next - x_curr);   // –азность между новым и текущим приближени€ми

    printf("%3d  %12.8f  %12.3f  %12.8f\n",iter, x_curr, f_curr, delta);
    if delta < eps then
        break;
    end
    x_prev = x_curr;
    x_curr = x_next;
end
printf("----------------------------------------------------\n");
printf("Number of iterations: %d\n", iter-1);

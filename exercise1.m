% a)
clear; clc;
f = @(x) 5*x.^3 - 5*x.^2 + 6*x - 2;

x = 0:0.01:1;                       
plot(x, f(x)); grid on; yline(0);
xlabel('x'); ylabel('f(x)'); title('f(x) = 5x^3 - 5x^2 + 6x - 2');

names = {'Bisection', 'False Position'};
for m = 1:2
    xl = 0; xu = 1; xr = NaN; ea = Inf; i = 0;
    fprintf('\n%s\n  i      xL      xU      xr   f(xr)    ea(%%)\n', names{m});
    while ea >= 10 && i < 50
        i = i + 1; old = xr;
        fl = round(f(xl),4); fu = round(f(xu),4);
        if m == 1
            xr = round((xl + xu)/2, 4);
        else
            xr = round(xu - fu*(xl - xu)/(fl - fu), 4);
        end
        fr = round(f(xr),4);
        if i > 1, ea = round(abs((xr - old)/xr)*100, 4); end
        fprintf('%3d %7.4f %7.4f %7.4f %7.4f %8.4f\n', i, xl, xu, xr, fr, ea);
        if fr == 0, break; elseif fl*fr < 0, xu = xr; else, xl = xr; end
    end
    fprintf('Root = %.4f\n', xr);
end


clear; clc;
Vs = 3; R = 1000; VT = 0.026; n = 1;
Is = 1e-19;          
xl = 0.8; xu = 1.2;  
f = @(v) Vs - Is*(exp(v/(n*VT)) - 1)*R - v;

if f(xl)*f(xu) > 0
    error('No sign change in [%.4f, %.4f]. Change the interval.', xl, xu);
end

xr = NaN; ea = Inf; i = 0;
fprintf('  i      xL      xU      xr   f(xr)    ea(%%)\n');
while ea >= 5 && i < 50
    i = i + 1; old = xr;
    fl = round(f(xl),4);
    xr = round((xl + xu)/2, 4);
    fr = round(f(xr),4);
    if i > 1, ea = round(abs((xr - old)/xr)*100, 4); end
    fprintf('%3d %7.4f %7.4f %7.4f %7.4f %8.4f\n', i, xl, xu, xr, fr, ea);
    if fr == 0, break; elseif fl*fr < 0, xu = xr; else, xl = xr; end
end
fprintf('VD = %.4f V, ID = %.4f mA\n', xr, (Vs - xr)/R*1000);

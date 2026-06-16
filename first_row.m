function [M,v,theta,x,r] = first_row(theta_o,x_o,r_o,M_o,x2,n,g,C)
v = zeros(n+1); theta = v; mu = v; M = v; x = v; r = v; % initialize matrices
theta(1,1:n+1) = linspace(0,theta_o,n+1); % initial flow angles at wall
x(1,1) = x_o; r(1,1) = r_o; v(1,1) = PrandtlMeyer(M_o,g,'nu','r'); M(1,1) = M_o; % find prandtl meyer angle and mach

% Parabolic profile equations
if C == 'p'
A = tan(theta_o)/(2*x2); % coefficient for parabolic wall contour
rx = @(x) A.*x.^2+r_o; % parabolic wall contour formula
elseif C == 'c'
% circular profile equations
R = sqrt(x2^2+(x2/tan(theta_o))^2);
rx = @(x) -sqrt(R^2-x^2)+(r_o+R);
end

for i = 2:n+1
    if x2 == 0, x(1,i) = x_o; r(1,i) = r_o; % special case for vertex expansion section
    elseif C == 'p'
    x(1,i) = tan(theta(1,i))/(2*A); % slope of wall contour equal to flow angle
    r(1,i) = rx(x(1,i));
    elseif C == 'c'
        x(1,i) = R*tan(theta(1,i))/sqrt(tan(theta(1,i))^2+1);
        r(1,i) = rx(x(1,i));
    end
    v(1,i) = theta(1,i);
    M(1,i) = PrandtlMeyer(v(1,i),g,'M','r');
    
end
end

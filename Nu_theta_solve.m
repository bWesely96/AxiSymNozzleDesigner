function [v, theta, M] = Nu_theta_solve(R1,R2,R3,T1,T2,V1,V2,M1,M2,i,j,g)
% inputs all properties of the previous 2 points on C+ and C- chars
% A and B are standard axisymmetric compatibility equations in matrix form
% finite differences are substituted for the differentials
% (11 52 & 11 53, p335. in Anderson Modern Compressible flow 2nd ed.)

% if previous point on C+ char is on axis
% equations are simplified because theta and R are zero
if j == i + 1
A = [1 1;2 -1];
B = [(T2+V2)+(R3-R2)/((sqrt(M2^2-1)-cotd(T2))*R2) T1-V1]';
% all other mesh points
else
A = [1 1;1 -1]; 
B = [(T2+V2)+(R3-R2)/((sqrt(M2^2-1)-cot(T2))*R2) (T1-V1)-(R3-R1)/((sqrt(M1^2-1)+cot(T1))*R1)]';
end
F = A\B;
theta = F(1);
v = F(2);
M = PrandtlMeyer(v,g,'M','r');
end
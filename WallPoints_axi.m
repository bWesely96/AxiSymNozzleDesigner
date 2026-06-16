function [Xp Yp] = WallPoints_axi(X,Y,m2,T,N)

Yp = zeros(1,N); % initialize wall points
Xp = zeros(1,N); 
A = [1 -tan((T(1,N+1)+T(2,N+1))/2); 1 -m2(1)]; % matrices to solve 2x2 system for first wall point
B = [Y(1,N+1)-tan((T(1,N+1)+T(2,N+1))/2)*X(1,N+1) Y(2,N+1)-m2(1)*X(2,N+1)]';
A = linsolve(A,B);
Xp(1) = A(2); Yp(1) = A(1); 

for i = 2:N % all other points
A = [1 -tan((T(i,N+1)+T(i+1,N+1))/2); 1 -m2(i)];
B = [Yp(i-1)-tan((T(i,N+1)+T(i+1,N+1))/2)*Xp(i-1) Y(i+1,N+1)-m2(i)*X(i+1,N+1)]';
A = linsolve(A,B);
Xp(i) = A(2); Yp(i) = A(1);  

end
end
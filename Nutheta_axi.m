function [M,v,theta,x,r] = Nutheta_axi(v,theta,x,r,M,N,g)
for i = 2:N+1 % counts rows
for j = i:N+1 % counts columns, starting at diagonals 
        if i == j % defines corner points  *** Point 1: (i,j-1), Point 2: (i-1,j) ***
            theta(i,j) = 0; r(i,j) = 0; m1 = tan(theta(i-1,j)-asin(1/M(i-1,j)));
            x(i,j) = x(i-1,j)+(r(i,j)-r(i-1,j))/m1;
            v(i,j) = theta(i-1,j)+v(i-1,j)-1/(sqrt(M(i-1,j)^2-1)-cot(theta(i-1,j)));
            M(i,j) = PrandtlMeyer(v(i,j),g,'M','r');
        else % all other points
           m1 = tan(theta(i-1,j)-asin(1/M(i-1,j))); m2 = tan(theta(i,j-1)+asin(1/M(i,j-1)));
           x(i,j) = (r(i,j-1)-r(i-1,j)+m1*x(i-1,j)-m2*x(i,j-1))/(m1-m2);
           r(i,j) = m2*(x(i,j)-x(i,j-1))+r(i,j-1);
           [v(i,j), theta(i,j), M(i,j)] = Nu_theta_solve(r(i,j-1),r(i-1,j),r(i,j),theta(i,j-1),theta(i-1,j),v(i,j-1),v(i-1,j),M(i,j-1),M(i-1,j),i,j,g);
        end
end
end
end
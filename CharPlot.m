function CharPlot(X,Y,Xi,Yi,xp,yp,C)
[n,m] = size(X);
% C is how the initial points are represented, p means there is one initial
% point, or a vertex in the expansion section, v means the initial points
% are a vector, or there is a smooth expansion section
% plots all of the inner point characteristics
for i = 1:n
    if C == 'p'
    plot([Xi,X(1:i-1,i)',X(i,i:n),xp(i)],[Yi,Y(1:i-1,i)',Y(i,i:n),yp(i)],'b')
    hold on
    plot([Xi,X(i,1:i-1),X(i:n,i)',xp(i)],[-Yi,-Y(i,1:i-1),-Y(i:n,i)',-yp(i)],'b')
    hold on
    elseif C == 'v'
    plot([Xi(i),X(1:i-1,i)',X(i,i:n),xp(i)],[Yi(i),Y(1:i-1,i)',Y(i,i:n),yp(i)],'b')
    hold on
    plot([Xi(i),X(i,1:i-1),X(i:n,i)',xp(i)],[-Yi(i),-Y(i,1:i-1),-Y(i:n,i)',-yp(i)],'b')
    hold on
    end
end 
end
        
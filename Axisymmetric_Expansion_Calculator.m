clc
clear

% **DISCRIPTION**
% This program uses the method of characteristics to solve for ideal 
% conical gas nozzle geometries. The program outputs 2 figures depicting
% characteristic and mach field, as well as the exit mach,
% area ratio, and area ratio error.
%
% **INPUTS**
% -Max turning angle "thetai"
% Maximum turning angle, thetai ,directly affects the exit mach number and 
% area ratio. 
%
% -Number of waves "n" 
% Number of finite waves to approximate prandtl meyer expansion. n can be
% increased for a more detailed wall geometry at expense of
% computational time. A good starting value is 100.
%
% -Starting points "xi,x2,ri"
% these are the initial non-dimensionalized points where calculations are
% started. The origin is the center of the throat, (xi,ri) is the throat
% diameter, and x2 (optional) is the length of the expansion section.
%
% -initial properties "Mi,g"
% Mi is the throat mach number which is 1 by definition and g is the
% ratio of specific heats
%
% -Exp_Profile
% This varible controls the contour of the concave expansion section where
% the waves emanate. This can be a vertex for a minimum length nozzle or a
% circular, parabolic, or cubic profile.
% 
% **FUNCTIONS**
% -first_Row
% This function solves for the properties along the expansion given the
% change in flow angle defined by the wall contour.
%
% -Nutheta_axi
% This function iterates throught the expansion matrix using data from the
% previous points.
% -Nu_theta_solve
%
% This is the core function that solves the approximated compatibility
% equations for the properties at a new point.
%
% -WallPoints
% After the characteristic mesh has been defined, this function determines
% the wall points.

% **GIVEN INPUTS**
n = 50; % Number of waves
g = 1.4; % Specific heat ratio
xi = 0; % Nozzle starting point
x2 = 1; % Throat end point
ri = 1; % Throat radius
Mi = 1; % Mach number at throat
Exp_Profile = 'p'; % expansion section profile
thetai = 25; % Maximum turning angle
fName = 'NozzlePts.txt'; % output file name

% v vertex (minimum length), p is parabolic, c is circular, and cu is cubic
if Exp_Profile == 'v', x2 = 0; end
% Mi is the throat mach
thetai = thetai*pi/180;

% **MEMORY ALLOCATION**
% the function first row initializes all the property and coordinate
% arrays
[M,v,theta,x,r] = first_row(thetai,xi,ri,Mi,x2,n,g,Exp_Profile);

% **CORE CALCULATIONS**
% Nutheta_axi does nearly all the grunt work calculating all the properties
% and every point
[M,v,theta,x,r] = Nutheta_axi(v,theta,x,r,M,n,g);

% **WALL POINT CALCULATIONS**
% WallPoints_axi is similar to the planar wall points function, but adapted
% to work with points instead of regions
m2 = tan((theta(2:n+1,n+1)+asin(1./M(2:n+1,n+1)))');
[xp, rp] = WallPoints_axi(x,r,m2,theta,n); 

% **PLOTTING AND VISUALIZATION
XX = DiagFill(x,'p'); RR = DiagFill(r,'p'); MM = DiagFill(M,'p'); % populates lower half of matrices
XPlot = XX(2:n+1,2:n+1); RPlot = RR(2:n+1,2:n+1);
subplot(2,1,1);
CharPlot(XPlot,RPlot,x(1,2:n+1),r(1,2:n+1),xp,rp,'v'); daspect([1,1,1]);
hold on
plot([x(1,:) xp],[r(1,:) rp],'r') % plots the nozzle walls
title('Nozzle Wall and Characteristic Points')
xlabel('Length (m)')
ylabel('Radius (m)')
hold on 
plot([x(1,:) xp],[-r(1,:),-rp],'r')
subplot(2,1,2);
RF = [DiagFill(r,'n') [rp rp(n)]';-rp -rp(n) -rp(n)];
XF = [XX [xp xp(n)]'; xp xp(n) xp(n)];
MF = [MM MM(:,n+1); MM(n+1,:) MM(n+1,n+1)];
colormap jet
contourf(XF,RF,MF,64,'linestyle','none'); daspect([1,1,1]);
title('Mach Number')
xlabel('Length (m)')
ylabel('Radius (m)')
colorbar
% **OUTPUT DATA
AAt = @(M) ((g+1)./2).^(-(g+1)./(2.*(g-1))).*(1+(g-1)./2.*M.^2).^((g+1)./(2.*(g-1)))/M;
fprintf('Me = %f \nArea Ratio = %f \nArea Ratio error = %f \n',M(n+1,n+1),(rp(n)/ri)^2,abs((AAt(M(n+1,n+1))-(rp(n)/ri)^2)/AAt(M(n+1,n+1))));
% **WRITE FILE
fid = fopen(fName,'w');
Xx = [x(1,:) xp]; Yy = [r(1,:) rp];
fprintf(fid,'**NOZZLE WALL PROFILE**\n');
fmt = "%4.5f %4.5f\n";
for i1 = 1:length(Xx)
    fprintf(fid,fmt,Xx(i1),Yy(i1));
end
fclose(fid);





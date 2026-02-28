function Reprez3Dmesh(a)
uicontrol('Style','PopupMenu',...
 'Units','normalized',...
 'Position',[0.9 0.85 0.06 0.05],...
 'String','1|2|3|4',...
 'Value', a,...
 'Callback','a=get(gco, ''Value'');close;Reprez3Dmesh(a);');
switch a
    case 1
[X, Y] = meshgrid(-pi:pi/10:pi); % meshgrid pe intervalul -pi,pi 
Z = sin (X) .* sin (Y); % calculam Z
subplot('position',[0.1 0.53 0.5 0.4])
mesh (X,Y,Z); % reprezentam 3-D cu mesh 
grid on
xlabel('x')
ylabel('y')
zlabel('z')
title('Reprezentare mesh')
subplot('position',[0.4 0.1 0.5 0.4])
surf (X,Y,Z); % reprezentam 3-D cu surf
grid on
xlabel('x')
ylabel('y')
zlabel('z')
title('Reprezentare surf')
    case 2
[X, Y] = meshgrid(-pi:pi/10:pi); % meshgrid pe intervalul -pi,pi 
Z = sin (X) .* cos (Y); % calculam Z
subplot(221)
surf (X,Y,Z); % reprezentam 3-D cu mesh 
grid on
xlabel('x')
ylabel('y')
zlabel('z')
title('fara shading')
subplot(222)
surf (X,Y,Z); % reprezentam 3-D cu surf
shading('interp');
xlabel('x')
ylabel('y')
zlabel('z')
title('shading interp')
subplot(223)
surf (X,Y,Z); % reprezentam 3-D cu surf
shading('flat');
xlabel('x')
ylabel('y')
zlabel('z')
title('shading flat')
subplot(224)
surf (X,Y,Z); % reprezentam 3-D cu surf
shading('faceted');
xlabel('x')
ylabel('y')
zlabel('z')
title('shading faceted')
    case 3
        subplot(221) 
 sphere % sfera cu valoare implicita
 axis equal
 title('Sfera')
subplot(222)
 sphere(8) % sfera cu n=8
 axis equal
 title('Sfera cu n=8')
subplot(223)
 sphere(50) % sfera cu n=50
 axis equal
 title('Sfera cu n=50')
subplot(224)
[x,y,z] = sphere(25); % dam valori matricilor x,y,z
surf(x-3,y-2,z); % reprezentam grafic cu translatie
hold on
surf(x*2,y*2,z*2); % reprezentam grafic la alta scala 
title('Sfera') 
    case 4
        [x,y,z]=ellipsoid(2,0,2,2,1,1);
surf(x,y,z);
axis([0 4 -2 2 0 4]);
hold on
contour(x,y,z);
title('Elipsoid')
end
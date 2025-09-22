% in this code you will give a degree and it will null the array factor 
% in that desired degree

% note : the code below assumes access to all phases

teta = linspace(0,pi,2000);                          %space angle teta
N=4;                                                 %number of elements in the array 
nullphi = input('desired angle for nulling : ');     %desired direction for null point
pps = 2*pi/N-pi*cosd(nullphi);                       %calculation of progressive phase shift
u = pi*cos(teta);                                    
AF= sin(N.*((u+pps)/2))./sin((u+pps)/2);             %array factor calculation
AF=abs(AF);
AF=20*log10(AF);                                     % turn into db 
figure()
plot(teta*180/pi,AF);                                %plot array factor
ylim([-60 20]);
title(sprintf('nulling the %.2f degree',nullphi));

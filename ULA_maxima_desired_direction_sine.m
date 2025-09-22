%sinosidal array factor form :
%in this code lambda is not important because d= lambda/2
%you can ignore the line that includes information of lambda


teta = 0:pi/5000:pi;                            %space angle teta
N=10;                                           %number of antennas in the line 
lambda = 6e10;                                  %lambda 
d=lambda/2;                                     %distance between adjacent elements  
phi = input('desired angle for maxima : ');     %desired direction for maxima
pps = -pi*cosd(phi);                            %calculation of progressive phase shift
u=(2*pi*d/lambda)*cos(teta)+pps;                %phase shift beween two adjacent antennas until far field position
AF = sin(N/2*u)./sin(u/2);                      %array factor simplified formula

plot(teta*180/pi ,20*log10(abs(AF)));           %plot in cartesian form 
axis([0 180 -80 30])                            %confine the range 

%polarpattern(teta*180/p
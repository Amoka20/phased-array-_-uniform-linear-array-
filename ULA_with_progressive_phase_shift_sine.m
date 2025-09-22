%sinosidal array factor form :
%in this code lambda is not important because d= lambda/2
%you can ignore the line that includes information of lambda


teta = 0:pi/1000:pi;                            %space angle teta
N=10;                                           %number of antennas in the line 
pps = input("desired progressive phase shift : ");
lambda = 6e10;                                  %lambda 
d=lambda/2;                                     %distance between adjacent elements                  
u=(2*pi*d/lambda)*cos(teta)+pps; 
AF = sin(N/2*u)./sin(u/2);                      %array factor simplified formula

plot(teta*180/pi ,20*log10(abs(AF)));           %plot in cartesian form 
axis([0 180 -80 30])                            %confine the range 

%polarpattern(teta*180/pi,20*log10(abs(AF)))    %plot in polar coordinate form
%exponential form of the linear array factor :

teta = 0:pi/1000:pi;                         %space angle teta
N=20;                                        %number of antennas in the line  
pps = input('desired progressive phase shift: ');     %desired direction for null point
u=pi*cos(teta)+pps;                          %phase shift beween two adjacent antennas until far field position 
AF=zeros(size(teta));                       
for n= 0:N-1    
AF=AF + exp(1j*u*n);                         %summation of exponentials to form the arary factor
end

plot(teta*180/pi ,20*log10(abs(AF)));        %plot the array factor 
title("N=20 (number of antenna)");
axis([0 180 -80 30])                         %for limiting shown db range

%polarpattern(teta*180/pi,20*log(abs(AF))); %polar demonstration of AF
%in

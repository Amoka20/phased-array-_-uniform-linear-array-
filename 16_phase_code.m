temp=load('PhasW.mat', 'PV2');
newname=temp.PV2;
Pshifter1=newname(101,:,1);
Pshifter2=newname(101,:,2);
Pshifter3=newname(101,:,3);
Pshifter4=newname(101,:,4);

temp=load('AmpW.mat', 'PV2');
newname=temp.PV2;
amp1=newname(101,:,5);
amp2=newname(101,:,2);
amp3=newname(101,:,3);
amp4=newname(101,:,4);


% define independent variable(voltage)
voltage = linspace(0,10,11);

Newvoltage = linspace(0,10,16);
Pshifter1 = interp1(voltage,Pshifter1,Newvoltage,"linear");
Pshifter2 = interp1(voltage,Pshifter2,Newvoltage,"linear");
Pshifter3 = interp1(voltage,Pshifter3,Newvoltage,"linear");
Pshifter4 = interp1(voltage,Pshifter4,Newvoltage,"linear");

amp1 = interp1(voltage,amp1,Newvoltage,"linear");
amp2 = interp1(voltage,amp2,Newvoltage,"linear");
amp3 = interp1(voltage,amp3,Newvoltage,"linear");
amp4 = interp1(voltage,amp4,Newvoltage,"linear");

Pshifter1 = Pshifter1*pi/180;
Pshifter2 = Pshifter2*pi/180;
Pshifter3 = Pshifter3*pi/180;
Pshifter4 = Pshifter4*pi/180;

colPhase1=zeros(1800,1);
colPhase2=zeros(1800,1);
colPhase3=zeros(1800,1);
colPhase4=zeros(1800,1);
ampcal=zeros(1800,1);

teta=0:0.1:179.9;
a1=0;
b1=0;
c1=0;
d1=0;

for i=1:1800
x=pi*cosd(teta(i));
res=5;
y=0;
for a=1:16
 for b=1:16
  for c=1:16
   for d=1:16
     y=abs(amp1(a)*exp(1j*Pshifter1(a))+amp2(b)*exp(1j*(x) ...
         +1j*Pshifter2(b))+amp3(c)*exp(2j*(x)+1j*Pshifter3(c))+amp4(d)*exp(3j*(x)+1j*Pshifter4(d)));
     if(y<res)
      res=y;
      a1=a;
      b1=b;
      c1=c;
      d1=d;
     end
   end
  end
 end    
end

ampcal(i)=20*log10(res);
colPhase1(i)=a1;
colPhase2(i)=b1;
colPhase3(i)=c1;
colPhase4(i)=d1;
end

data = [colPhase1,colPhase2,colPhase3,colPhase4,ampcal];
filename = 'exhaustiveSearch2.xlsx'; % Name of the file
writematrix(data, filename);

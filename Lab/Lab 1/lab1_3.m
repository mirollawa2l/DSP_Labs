T0=10;
n=0:5*T0;
x=sin(2*pi*n/T0);
stem(n,x);
Ptot=sum(x(1:T0).^2)/T0

n2=0:12;
x2=sin(2*pi*n2/T0);
stem(n2,x2);
E2=sum(x2.^2)
P2=sum(x2(1:T0).^2)/T0


n3=0:1005;
x3=sin(2*pi*n3/T0);
stem(n3,x3);
E3=sum(x3.^2)
P3=sum(x3(1:T0).^2)/T0




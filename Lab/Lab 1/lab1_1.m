n= -3:7;
x=zeros(length(n),1);
x(n==0)=2;
x(n==2)=1;
x(n==3)=-1;
x(n==4)=3;
stem(n,x)
%y1[n]=x[n-2]; %delayed by 2 samples
n1=n-2;
subplot(2,2,1);
stem(n1,x);
title('y1');
%y2[n]=x[n+1]; %advanced by on sample
n2=n+1;
subplot(2,2,2);
stem(n2,x);
title('y2');
%y3[n]=x[-n]; %flipped version
n3=-n;
subplot(2,2,3);
stem(n3,x);
title('y3');
%y4[n]=x[-n+1]; %flipped then advance
n4=-n+1;
subplot(2,2,4);
stem(n4,x);
title('y4');
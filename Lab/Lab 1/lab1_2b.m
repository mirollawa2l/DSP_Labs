k=[1,2,4,6];
n=0:9;
for i =1:length(k)
    wk=2*pi*k(i)/5;
    x=sin(wk*n);
    subplot(2,2,i);
    stem(n,x);
end


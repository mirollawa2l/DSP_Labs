N=12;
n=0:2*N-1;
M=[4,5,6,7,10]
for i =1:length(M)
    x=sin(2*pi*M(i)*n/N);
    subplot(2,2,i);
    stem(n,x);
end




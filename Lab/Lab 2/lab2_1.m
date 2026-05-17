nx=[-3 -2 -1];
nh=[-6 -5 -4 -3 -2 -1];
x=[1 2 3];
h=[9 8 5 32 5 3];
M=length(x);
N=length(h);
ny= M+N-1;
y=zeros(1,ny);
for u=1:N
x1=h(u)*[zeros(1,u-1) x zeros(1,N-u)];
y=y+x1;
end
y
ny_range = nx(1) + nh(1) : nx(end) + nh(end);
stem (ny_range,y)


ymat=zeros(1,ny);
for n=1:ny
       for k = max(1, n-N+1):min(n, M)
        ymat(n) = ymat(n) + x(k) * h(n-k+1);
    end
end

stem(ny_range, ymat);


y_conv = conv(x, h);

stem(ny_range,y_conv)
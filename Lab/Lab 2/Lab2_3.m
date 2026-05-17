fs = 1000;          
x1 = ones(1, 2*fs); 
x2 = ones(1, 5*fs) * 2; 

y = conv(x1, x2) / fs;
t = linspace(-1, 6, length(y));
plot(t, y);


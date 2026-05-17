x = [1, 1, 1];  
h = [1, 0.5];   
y = conv(x, h);

n = 0:length(y)-1;

stem(n, y);

b = [1, 0.5]; 
a = [1];      

H = tf(b, a, -1);

H



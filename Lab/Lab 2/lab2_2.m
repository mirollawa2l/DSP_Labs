x = ones(1,10); 
b = [1 0.5 2];  
a = [1];        
y1 = filter(b, a, x);

stem(y1);

a2 = [1 -0.8];
b2 = [1];      
y2 = filter(b2, a2, x);

stem(y2);


b3 = [0 1]; 
a3 = [1 -0.8];
y3 = filter(b3, a3, x);

stem(y3)

x = [1 1 1 1 1 1 1 2 1 1 1 1]; 
b = (1/5) * ones(1,5); 
a = 1;  
y_avg = filter(b, a, x);

stem(y_avg)


x = [1 1 1 1 1 2 1 1 1 1 1]; 
b = [1 -1];  
a = 1;
y_diff = filter(b, a, x);

stem(y_diff)
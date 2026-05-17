x1 = [1, 2, 4]; 
h1 = [1, 1, 1];
y1 = conv(x1, h1);
n1 = 0:length(y1)-1;
subplot(2,2,1);
stem(n1, y1);

x2 = [0, 1, -2, 3, -4];
h2 = [0.5, 1, 2, 1, 0.5];
y2 = conv(x2, h2);
n2 = 0:length(y2)-1;
subplot(2,2,2);
stem(n2, y2);

x3 = [1, 2, 3, 4];
h3 = [4, 3, 2, 1];
y3 = conv(x3, h3);
n3 = 0:length(y3)-1;
subplot(2,2,3);
stem(n3, y3);

x4 = [1, 2, 3, 4];
h4 = [1, 2, 3, 4];
y4 = conv(x4, h4);
n4 = 0:length(y4)-1;

subplot(2,2,4);
stem(n4, y4);

b = [0.03 -0.02 0.01 0 0];       
a = [1 -2.8 3.02 -1.468 0.27];   
H = tf(b, a, -1);

figure;
zplane(b, a);
title('Pole-Zero Plot');
p = roots(a);
if all(abs(p) < 1)
    disp('System is STABLE');
else
    disp('System is UNSTABLE');
end
%I
x = 5 * ones(1, 50);
y_zero = filter(b, a, x);
figure;
stem(0:49, y_zero);
title('Output with Zero Initial Conditions');
xlabel('n'); 
ylabel('y[n]');
% II
y_init = [-0.2 0.3 0 0]; 
[y_nonzero, zf] = filter(b, a, x, y_init);
figure;
stem(0:49, y_nonzero);
title('Output with Non-Zero Initial Conditions');
xlabel('n'); ylabel('y[n]');

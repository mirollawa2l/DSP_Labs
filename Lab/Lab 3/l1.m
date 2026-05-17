b = [2 5 9 5 3];  
a = [5 45 2 1 1]; 

clear tf
H = tf(b, a, -1);
[sos, g] = tf2sos(b, a);
zplane(b, a);
title('Z-Plane of the System');
poles = roots(a);
is_stable = all(abs(poles) < 1);
if is_stable
    disp('The system is STABLE.');
else
    disp('The system is UNSTABLE.');
end


pzmap(tf(b, a, -1));
title('Pole-Zero Map');
x = [1 zeros(1, 49)];
y = filter(b, a, x);
figure;
stem(0:49, y);
title('Impulse Response');
xlabel('n'); ylabel('y[n]');
freqz(b, a, 512);

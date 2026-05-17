syms n z
x1 = heaviside(n);
X1 = ztrans(x1, n, z);
disp('Z-transform of u(n):');
disp(X1);

x2 = 2^n * heaviside(n);
X2 = ztrans(x2, n, z);
disp('Z-transform of 2^n * u(n):');
disp(X2);

x3 = n * heaviside(n);
X3 = ztrans(x3, n, z);
disp('Z-transform of n * u(n):');
disp(X3);

b = [18 0 0 0];   
a = [18 3 -4 -1];  

[r, p, k] = residuez(b, a);

disp('Residues:'); disp(r);
disp('Poles:'); disp(p);
disp('Direct Term:'); disp(k);

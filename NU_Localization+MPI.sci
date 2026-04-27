clc;
clear;
eps=0.001;
function l=fu(x), l=0.3*(cos(x))^2 - log(x) + 2; 
endfunction;
x=0.5:0.1:1.5;

subplot(2,1,1);
x_v = 7:0.1:8;
plot2d(x_v, fu(x_v), 2,"065");
xtitle("Localization f(x)=0");
xgrid();

subplot(2,1,2); // Ќижн€€ часть окна
function y1 = g1(x), y1 = log(x) - 2; endfunction;
function y2 = g2(x), y2 = 0.3*(cos(x))^2; endfunction;
x_loc = 7:0.01:8; // ƒиапазон локализации
plot2d(x_loc, g1(x_loc), 3);
plot2d(x_loc, g2(x_loc), 5);
xtitle("Intersection of two functions");

//вычислим производную и вы€сним услови€ сходимости
DD=diag(numdiff(fu,x))';
minDD=min(abs(DD));
maxDD=max(abs(DD));
tau=2/(maxDD+minDD);
function l=fi(x), l=x + tau*fu(x); endfunction;
Ds=diag(numdiff(fi,x))';
q=max(abs(Ds));
if(q<1)
	printf("Method can be used\n");
end
X=7;
eps1=eps*(1-q)/q;
Step=ceil(log(eps1*(1-q)/abs(fu(X)-X))/log(q))
for i=1:Step
  XK=X;
  X=fi(X);
  printf("Step %d |x(%d)=%f | f(x)=%f | delta %f\n",i, i, XK,X,abs(X-XK));
end;
apost = (q/(1-q)) * abs(X - XK);
printf("Aposteriori error estimate: %f\n", apost);


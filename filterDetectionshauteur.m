function [xpassed,ypassed]=filterDetectionshauteur(x,y,ymax)
a=length(x);
xpassed=[];
ypassed=[];
n=1;
for i=1:a
    if y<ymax
        xpassed(n)=x(i);
        ypassed(n)=y(i);
        n=n+1;
    end
end
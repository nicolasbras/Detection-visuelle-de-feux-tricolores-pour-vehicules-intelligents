function [xpassed,ypassed]=filterMultiple(x,y,boxSize)
    a=length(x);
    xpassed=[];
    ypassed=[];
    n=1;
    for i=1:a
        e=0;
        for j=1:a
            if i~=j && sqrt((x(i)-x(j))^2+abs(y(i)-y(j))^2)<boxSize
                e=1;
            end
        end
        if e==0
            xpassed(n)=x(i);
            ypassed(n)=y(i);
            n=n+1;
        end
    end
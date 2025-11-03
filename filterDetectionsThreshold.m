function [xpassed,ypassed]=filterDetectionsThreshold(x,y,maxVals,threshold)
    b=size(x,2);
    xpassed=[];
    ypassed=[];
    n=1;
    for i=1:b
        if maxVals(i)>threshold
            xpassed(n)=x(i);
            ypassed(n)=y(i);
            n=n+1;
        end
    end
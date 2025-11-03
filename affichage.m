function x=affichage(x,y,boxSize)
    a=length(x);
    for i=1:a
        xrp=min(x(i),640);
        yrp=min(y(i),480);
        rectangle('Position',[xrp-boxSize/2 yrp-boxSize/2 boxSize boxSize],'FaceColor',[1,0,0],'EdgeColor',[1,0,0]);
    end
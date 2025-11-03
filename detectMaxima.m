function  [x,y,maxVals] = detectMaxima(RGYB, nrMaxima,boxSize)
    x=zeros(1,nrMaxima);
    y=zeros(1,nrMaxima);
    maxVals=zeros(1,nrMaxima);
    copie=RGYB;
   
    for i=1:1:nrMaxima
       
        %[M,I]=max(RGYB,[],'all');
       % [x1,y1]=ind2sub(size(RGYB,I));
        [maxlignes,in]=max(copie,[],2);

        [M,c]=max(maxlignes);

        x(i)=in(c) ;  %x et y inverser
        y(i)=c;
       
        maxVals(i)=M;
       
        xrp=min(x(i)+boxSize/2, 640);
        yrp=min(y(i)+boxSize/2,480);
        xrm=max(x(i)-boxSize/2,1);
        yrm=max(y(i)-boxSize/2,1);
        copie(yrm:yrp,xrm:xrp)=0;


    end

    %[l,c]=size(RGYB);
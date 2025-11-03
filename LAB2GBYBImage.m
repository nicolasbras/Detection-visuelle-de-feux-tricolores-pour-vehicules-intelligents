function rgyb = LAB2GBYBImage(lab)
    size(lab)
    [a,b,c]=size(lab);
    rgyb=zeros(a,b);
    rgyb(:,:)=lab(:,:,1).*(lab(:,:,2)+lab(:,:,3));
end

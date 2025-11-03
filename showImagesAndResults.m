function showImagesAndResults(start,stop,directory)
for img_index=start:stop
    tic;
    fichier=sprintf('frame_%06d.jpg',img_index);
    im_car=sprintf('%s%s',directory,fichier);
    im_mat=imread(im_car);
    imagesc(im_mat);
    new_im=deformatImages(im_mat);
    im2=RGB2LABImage(new_im);
    imagesc(im2);
    im3=LAB2GBYBImage(im2);
    imagesc(im_mat);
    subplot(1,1,1);
    [x,y,maxVals]=detectMaxima(im3,5,10);
    [xpassed,ypassed]=filterDetectionsThreshold(x,y,maxVals,1.3e4);
    [xpassed,ypassed]=filterDetectionshauteur(xpassed,ypassed,150);
    [xpassed,ypassed]=filterMultiple(xpassed,ypassed,30);

    xpassed
    affichage(xpassed,ypassed,10);
    hold on;
    toc;
    pause(1/24);
    hold off;
end
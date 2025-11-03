function lab = RGB2LABImage(rgb)   
    rgbl=RGBs2RGBLinearImage(rgb);
    xyz = RGBLinear2XYZImage(rgbl);
    lab = XYZ2LABImage(xyz);
end


function rgbl = RGBs2RGBLinearImage(rgb)
[a, b, c]=size(rgb);
rgbl=zeros(a,b,c);
    for i= 1:a
        for j= 1:b
            for k=1:c
                if rgb(i,j,k)<0.04045
                    rgbl(i,j,k)=rgb(i,j,k)/12.92;
                else
                    rgbl(i,j,k)=((rgb(i,j,k)+0.055)/1.055)^2.4;
                end
            end
        end
    end
end



function xyz = RGBLinear2XYZImage(rgbl)
    [a,b,c]=size(rgbl);
    rgbl1=reshape(rgbl,c,a*b);
    M=[0.4124 0.3576 0.1805;
        0.2126 0.7152 0.0722;
        0.0193 0.1192 0.9505];
    xyz=M*rgbl1;
    xyz=reshape(xyz,a,b,c);
end


function lab = XYZ2LABImage(xyz) 
    Xn=0.9505;
    Yn=1;
    Zn=1.0890;
    [a,b,c]=size(xyz);
    lab=zeros(a,b,c);
    lab(:,:,1)=116*f(xyz(:,:,2)/Yn)-16;
    lab(:,:,2)=500*(f(xyz(:,:,1)/Xn)-f(xyz(:,:,2)/Yn));
    lab(:,:,3)=200*(f(xyz(:,:,2)/Yn)-f(xyz(:,:,3)/Zn));
end

function nonlinearity = f(t)
    nonlinearity=(t>((6/29)^3)).*t.^(1/3)+(1-(t>((6/29)^3))).*(4/29+t.*1/3*(6/29)^2);
end

    

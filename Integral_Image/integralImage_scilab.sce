function finalimage= integralImage_scilab (img, orient)
    if argn(2) < 2 then
        orient = "upright";
    end
    if orient=="rotated" then //RSAT(x,y) = RSAT(x-1,y-1) + RSAT(x+1,y-1) - RSAT(x,y-2) + I(x,y) + I(x,y-1)
    [m, n] = size(img);
    finalimage = zeros(m, n);// Intiialise The Returned Value
    for y = 1:m
        for x = 1:n
            a = 0; b = 0; c = 0; d = 0; // Keeping Values Zero Default (In case Boundary Condition is not met)
            if (x-1 >= 1) & (y-1 >= 1) then //Boundary Coundtion Check
                a = finalimage(y-1, x-1); //RSAT(x-1,y-1)
            end
            if (x+1 <= n) & (y-1 >= 1) then //Boundary Coundtion Check
                b =finalimage(y-1, x+1); //RSAT(x+1,y-1)
            end
            if (y-2 >= 1) then //Boundary Coundtion Check
                c =finalimage(y-2, x);//RSAT(x,y-2)
            end
            d = img(y, x);//I(x,y)
            if (y-1 >= 1) then
                d = d + img(y-1, x);//I(x,y-1)
            end
            finalimage(y, x) = a + b - c + d; //RSAT(x,y) = RSAT(x-1,y-1) + RSAT(x+1,y-1) - RSAT(x,y-2) + I(x,y) + I(x,y-1)
        end
    end
    else// Default case (Sum of The left and Upper values)
       finalimage = cumsum(cumsum(img, 1), 2);
    end
endfunction

//Basic matrix

A = [1 2 3; 4 5 6; 7 8 9];
S = integralImage_scilab(A);
disp(S);



// Single element


A = [5];
S = integralImage_scilab(A);
disp(S);



// Row vector

disp("Test 3: Row vector");

A = [1 2 3 4];
S = integralImage_scilab(A);
disp(S);


// Column vector

A = [1;2;3;4];
S = integralImage_scilab(A);
disp(S);



// Zeros

A = zeros(4,4);
S = integralImage_scilab(A);
disp(S);



//Constant matrix

A = ones(3,3);
S = integralImage_scilab(A);
disp(S);



// Negative values

A = [-1 -2; -3 -4];
S = integralImage_scilab(A);
disp(S);



// Random matrix


A = grand(4,4,"uin",0,10);
S = integralImage_scilab(A);

disp("Input:");
disp(A);

disp("Integral:");
disp(S);

// Rotated integral


A = [1 2 3; 4 5 6; 7 8 9];
S_rot = integralImage_scilab(A, "rotated");

disp(S_rot);

// Compare upright vs rotated


A = grand(5,5,"uin",0,5);

S1 = integralImage_scilab(A);
S2 = integralImage_scilab(A, "rotated");

disp("Input:");
disp(A);

disp("Upright:");
disp(S1);

disp("Rotated:");
disp(S2);

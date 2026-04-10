function padded = padarray_scipy(img, reqsize, method) //PadArray implementation in Scilab
    [m, n] = size(img);
    pr = reqsize(1);
    pc = reqsize(2);
    img = double(img);
    padded = zeros(m + 2*pr, n + 2*pc);
    padded(pr+1:pr+m, pc+1:pc+n) = img;
    select method
    case "constant"
    case "replicate"
        padded(1:pr, pc+1:pc+n) = img(ones(pr,1), :);
        padded(pr+m+1:$, pc+1:pc+n) = img(m*ones(pr,1), :);
        padded(:,1:pc) = padded(:,pc+1*ones(1,pc));
        padded(:,pc+n+1:$) = padded(:,(pc+n)*ones(1,pc));
    case "symmetric"
        r1 = min(pr, m);
        r2 = min(pr, m);
        padded(1:pr, pc+1:pc+n) = img(r1:-1:1, :);
        padded(pr+m+1:$, pc+1:pc+n) = img(m:-1:m-r2+1, :);
        padded(:,1:pc) = padded(:,pc+1:2*pc);
        padded(:,pc+n+1:$) = padded(:,pc+n:-1:pc+n-pc+1);
    case "circular"
        r1 = min(pr, m);
        r2 = min(pr, m);
        padded(1:pr, pc+1:pc+n) = img(m-r1+1:m, :);
        padded(pr+m+1:$, pc+1:pc+n) = img(1:r2, :);
        padded(:,1:pc) = padded(:,pc+n-pc+1:pc+n);
        padded(:,pc+n+1:$) = padded(:,pc+1:pc+pc);

    else
        padded(1:pr, pc+1:pc+n) = img(min(pr,m):-1:1, :);
        padded(pr+m+1:$, pc+1:pc+n) = img(m:-1:max(1,m-pr+1), :);
        padded(:,1:pc) = padded(:,pc+1:2*pc);
        padded(:,pc+n+1:$) = padded(:,pc+n:-1:pc+n-pc+1);

    end

endfunction


function E = entropyfilt_scilab(im, domain, padding)

    if argn(2) < 2  //Default Value Setting
        domain = ones(9, 9);
    end

    if argn(2) < 3 then //Default Value Setting
        padding = "symmetric";
    end

    im = double(im);
    [m, n] = size(im);

    [dm, dn] = size(domain);
    r = floor(dm / 2);
    c = floor(dn / 2);

    padded = padarray_scipy(im, [r c], padding); //padding

    E = zeros(m, n); //Return Value Initialization

    for i = 1:m
        for j = 1:n

            window = padded(i:i+dm-1, j:j+dn-1); //mask creation

            vals = window(domain <> 0); //mask application
            vals = matrix(vals, -1, 1); //Array Flattening

            vals = double(vals);
            vals = vals(~isnan(vals));
            vals = vals(~isinf(vals)); //Invalid Values Removal

            vals = round(vals);
            vals = max(0, min(255, vals)); // integer conversion and limiting to [0,255] for bins

            if size(vals, "*") == 0 then //no validity of values, thenhist=0
                counts = zeros(256, 1);
            else // Manual histogram (histc not working)
                counts = zeros(256, 1);
                for k = 1:length(vals)
                    idx = vals(k) + 1;
                    counts(idx) = counts(idx) + 1;
                end
            end

            P = counts / sum(counts); //probablity calculation
            P = P(P > 0);

            E(i,j) = -sum(P .* log2(P)); //Entropy calculation

        end
    end

endfunction


//  Uniform image

img1 = ones(5,5) * 50;
E1 = entropyfilt_scilab(img1);

disp("Test 1: Uniform Image");
disp(E1);

// Random image
img2 = grand(5,5,"uin",0,255);
E2 = entropyfilt_scilab(img2);

disp("Test 2: Random Image");
disp(E2);
// Structured image
img3 = csvRead("image.csv")

E3 = entropyfilt_scilab(img3);

disp("Test 3: Structured Image");
disp(E3);
// Visual check

figure();
subplot(1,2,1);
Matplot(img3);
title("Input Image");

subplot(1,2,2);
Matplot(E3);
title("Entropy Output");

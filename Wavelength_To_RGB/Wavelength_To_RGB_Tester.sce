function color =  WavelengthToRGB_scilab(Value, class, Gamma) //Main Function
    if argn(2) < 2 then // Default argument Setting when low number of Arguments
        class = "double";
        Gamma = 0.80;
    elseif argn(2) < 3 then // Default argument Setting when low number of Arguments
        Gamma = 0.80;
    end
    MinValue = 300; //Range Set
    MaxValue = 800;
    // scalar case
    if size(Value, "*") == 1 then
        v = max(MinValue, min(MaxValue, Value));
        wl = GetWaveLengthFromDataPoint(v, MinValue, MaxValue);
        [r,g,b] =  DataPointToColor(wl, class, Gamma); //Main Algorithm Function Call
        color = [r g b];
    else
        // array case
        [m,n] = size(Value);
        color = zeros(m, n, 3); //intialising the returned value
        for i = 1:m 
            for j = 1:n
                v = max(MinValue, min(MaxValue, Value(i,j)));
                wl = GetWaveLengthFromDataPoint(v, MinValue, MaxValue);
                [r,g,b] =  DataPointToColor(wl, class, Gamma); //Main Algorithm Function Call
                color(i,j,1) = r; // putting in the values
                color(i,j,2) = g;
                color(i,j,3) = b;
            end
        end
    end
endfunction


function WaveLength = GetWaveLengthFromDataPoint(Value, MinValue, MaxValue)
    MinVisibleWaveLength = 350.0;
    MaxVisibleWaveLength = 650.0;

    WaveLength = (Value - MinValue) / (MaxValue - MinValue) * ...
        (MaxVisibleWaveLength - MinVisibleWaveLength) + MinVisibleWaveLength;
endfunction
function val = Adjust(Color, Factor, Gamma)
    if Color == 0 then
        val = 0;
    else
        val = (Color * Factor)^Gamma;
    end
endfunction
function [R, G, B] = DataPointToColor(Wavelength,class,gamma)// Main Wavelength to RGB Conversion Algorithm as mentioned in octave documentation

    Red = 0; Green = 0; Blue = 0; // Return Value Intialisation

    if Wavelength >= 380 & Wavelength <= 439 then
        Red   = -(Wavelength - 440) / (440 - 380); // Reverse Interpolation of red value
        Green = 0;
        Blue  = 1; //Blue Dominance

    elseif Wavelength >= 440 & Wavelength <= 489 then
        Red   = 0;
        Green = (Wavelength - 440) / (490 - 440); // Interpolation of green value
        Blue  = 1;//Blue Dominance

    elseif Wavelength >= 490 & Wavelength <= 509 then
        Red   = 0;
        Green = 1; //Green Dominance
        Blue  = -(Wavelength - 510) / (510 - 490); // Reverse Interpolation of blue value

    elseif Wavelength >= 510 & Wavelength <= 579 then
        Red   = (Wavelength - 510) / (580 - 510);
        Green = 1;//Green Dominance
        Blue  = 0;

    elseif Wavelength >= 580 & Wavelength <= 644 then
        Red   = 1; //Red Dominance
        Green = -(Wavelength - 645) / (645 - 580); //Reverse Interpolation of green value
        Blue  = 0;

    elseif Wavelength >= 645 & Wavelength <= 780 then
        Red   = 1;//Red Dominance
        Green = 0;
        Blue  = 0;

    else
        Red = 0; Green = 0; Blue = 0;
    end

    // Intensity correction factor (models human eye sensitivity)
    if Wavelength >= 380 & Wavelength <= 419 then
        factor = 0.3 + 0.7*(Wavelength - 380) / (420 - 380);//Increase in brightness at lower visible limit (violet region)
    elseif Wavelength >= 420 & Wavelength <= 700 then
        factor = 1.0;// Full intensity in main visible spectrum
    elseif Wavelength >= 701 & Wavelength <= 780 then
        factor = 0.3 + 0.7*(780 - Wavelength) / (780 - 700);// Decrease in brightness at upper visible limit (red region)
    else
        factor = 0.0;
    end

    // Gamma Intensity Scaling
    R = Adjust(Red, factor, Gamma);
    G = Adjust(Green, factor, Gamma);
    B = Adjust(Blue, factor, Gamma);
    // Data Type Conversion
    select class
    case "uint8" then
        R= uint8(round(R*255));
        G= uint8(round(G*255));
        B=uint8(round(B*255));
    case "uint16" then
        R= uint16(round(R*255));
        G= uint16(round(G*255));
        B=uint16(round(B*255));
    case "int16" then
        R= int16(round(R*255));
        G= int16(round(G*255));
        B= int16(round(B*255));
    end

endfunction



// Scalar input
c = WavelengthToRGB_scilab(500);
disp(c);

// Vector input (spectrum)

vals = 300:800;
RGB =  WavelengthToRGB_scilab(vals);

disp("Size of RGB:");
disp(size(RGB));   // should be 1 × N × 3

// Create display image (replicate vertically)
RGB_img = repmat(RGB, 50, 1);

// Display
figure();
Matplot(uint8(RGB_img * 255));
title("Spectrum 300–800 nm");

// Matrix input

A = [
    300 400 500;
    600 700 800
];

RGB2 = WavelengthToRGB_scilab(A);

disp("Size of RGB2:");
disp(size(RGB2));   // should be 2 × 3 × 3
figure();
Matplot(uint8(RGB2*255));
title("Matrix Color Mapping");

//  uint8 output

c_uint8 =  WavelengthToRGB_scilab(500, "uint8");
disp(c_uint8);

//  Clamping check

vals2 = [100 300 900];
RGB3 = WavelengthToRGB_scilab(vals2);

disp(RGB3);

RGB_img2 = repmat(RGB3, 50, 1);

figure();
Matplot(uint8(RGB_img2*255));
title("Clamped Values");

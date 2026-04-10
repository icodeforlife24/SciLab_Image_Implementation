# EntropyFilt - SciPy Implementation
## Overview
Computes the local entropy in a neighbourhood around each pixel in an image.

The entropy of the elements of the neighbourhood is computed as
```
E = -sum (P .* log2 (P))
```
where P is the distribution of the elements of im. The distribution is approximated using a histogram with nbins cells. If im is logical then two cells are used. For other classes 256 cells are used.

When the entropy is computed, zero-valued cells of the histogram are ignored.

The neighbourhood is defined by the domain binary mask. Elements of the mask with a non-zero value are considered part of the neighbourhood. By default a 9 by 9 matrix containing only non-zero values is used.

At the border of the image, extrapolation is used. By default symmetric extrapolation is used, but any method supported by the padarray function can be used. Since extrapolation is used, one can expect a lower entropy near the image border. 

## Arguments
### im :
Intakes the image that is to be processes
### domain :
Intakes the size of the square binary mask used to calculate the entropy

Default Value : 9
### padding :
Defines the type of padding used for edge pixels <br>
Possible Values:
- replicate
- symmetric
- circular
- constant

Default Value: "symmetric"

## Calling Sequence
```
entropyfilt (im) 
entropyfilt (im, domain) 
entropyfilt (im, domain, padding) 
```

## Output
| Input Type              | Output Shape |
| ----------------------- | ------------ |
| Scalar (not applicable) | —            |
| Vector (1×N)            | 1×N          |
| Matrix (M×N)            | M×N          |


## Test Cases

```
// Test 1: Uniform image (entropy = 0)
img = ones(5,5) * 100;
E = entropyfilt_scilab(img)
disp(E)

// Test 2: Simple pattern
img = [
    1 1 1;
    1 2 1;
    1 1 1
];
E = entropyfilt_scilab(img)
disp(E)

// Test 3: Random image
img = grand(5,5,"uin",0,255);
E = entropyfilt_scilab(img)
disp(E)

// Test 4: Larger image
img = grand(10,10,"uin",0,255);
E = entropyfilt_scilab(img)
disp(size(E))   // should be 10×10

// Test 5: Edge case (small image)
img = [50 50; 50 50];
E = entropyfilt_scilab(img)
disp(E)
```
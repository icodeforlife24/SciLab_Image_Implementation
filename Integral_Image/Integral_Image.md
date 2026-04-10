# IntegralImage - SciPy Implementation

## Overview
Calculate the integral image.

img is the input image for integral image calculation. If it is an RGB image (or higher dimension), each 2D plane is treated separately.

orient determines which integral image will be calculated. Its value must be the string "upright" (default) or "rotated".

The value of the integral image in the "upright" orientation, also called "summed-area table", at any poing (x, y) is the sum of all the pixels above and to the left of (x, y), inclusive, see .

When using the "rotated" option, Rotated Summed Area Table (RSAT) is calculated. It is defined as the sum of the pixels of a 45 degrees rotated rectangle with the bottom most corner at (x,y):
```
RSAT(x,y) = RSAT(x-1,y-1) + RSAT(x+1,y-1) - RSAT(x,y-2) + I(x,y) + I(x,y-1)
```
## Arguments
### img
Takes in the image to be processed

### orient

takes in orientation in which IntegralImage is to be computed

Possible Values :
- "upright"
- "rotated"

Default Value: "upright"

## Calling Sequence
```
integralImage_scilab (img) 
integralImage_scilab (img, orient) 
```

## Output

| Input Type | Output Shape  |
| ---------- | ------------- |
| Scalar     | 1×1           |
| Vector     | Same as input |
| Matrix     | M×N           |


## Test Cases 
```
// Test 1: Basic matrix
integralImage_scilab([1 2 3; 4 5 6; 7 8 9])

// Test 2: Single value
integralImage_scilab(5)

// Test 3: Row vector
integralImage_scilab([1 2 3 4])

// Test 4: Column vector
integralImage_scilab([1; 2; 3; 4])

// Test 5: Rotated integral
integralImage_scilab([1 2 3; 4 5 6; 7 8 9], "rotated")

// Test 6: Random matrix
integralImage_scilab(grand(5,5,"uin",0,10))
```
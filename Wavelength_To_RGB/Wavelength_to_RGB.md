# WavelengthToRGB - SciLab Implementation

## Function Overview

Convert wavelength in nm into an RGB value set.

Given a N-dimensional matrix wavelength with color values in nm, returns a RGB image with N+3 dimensions.
```
WavelengthToRGB_scilab(400)
    ⇒ [0.51222 0.00000 0.70849]

WavelengthToRGB_scilab([400 410])
    ⇒ 0.51222   0.49242
    ⇒ 0         0
    ⇒ 0.70849   0.85736
```
The rgb class can be specified with class. Possible values are double (default), uint8, uint16, and int16.
```
wavelength2rgb (400)
    ⇒ 0.51222  0.00000  0.70849

wavelength2rgb (400, "uint8")
    ⇒ 131    0  181
````
The luminance of colors can be adjusted with gamma which must a scalar value in the range [0 1]. Defaults to 0.8. 

## Arguments
### Wavelength :
The value to be converted can be
- Singular Value
- Range/Array <br>

Typical range: [300, 800]

### Class :
The value type in which data is to be obtained <br>
Possible value:
- uint16
- uint8
- int16
- Double

Default: "double"
### Gamma

The luminance of colors can be adjusted with gamma which must a scalar value in the range [0 1]. Defaults to 0.8.

## Calling Sequence

```
WavelengthToRGB_scilab(wavelength)
WavelengthToRGB_scilab(wavelength, class)
WavelengthToRGB_scilab(wavelength, class, gamma)
```

## Output
| Input Type | Output Shape |
| ---------- | ------------ |
| Scalar     | 1×3          |
| Vector     | 1×N×3        |
| Matrix     | M×N×3        |

## Test Cases
```
// Test 1: Scalar
WavelengthToRGB_scilab(400)

// Test 2: Vector
WavelengthToRGB_scilab([400 500 600])

// Test 3: Matrix
WavelengthToRGB_scilab([400 500; 600 700])

// Test 4: uint8 output
WavelengthToRGB_scilab(400, "uint8")

// Test 5: Out-of-range
WavelengthToRGB_scilab([200 900])
```


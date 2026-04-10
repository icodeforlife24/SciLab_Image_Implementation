from PIL import Image
import numpy as np

img = Image.open('C:/Users/shudd/OneDrive/Desktop/Sci_Lab_Implementaion/gray.png').convert('L')

arr = np.array(img)

np.savetxt("C:/Users/shudd/OneDrive/Desktop/Sci_Lab_Implementaion/image.csv", arr, delimiter=",", fmt='%d')

print("Done")
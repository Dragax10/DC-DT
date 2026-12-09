# usage: pipeline.py <workdir> <models_dir> name [name...]   (src/<name>.png -> out/<name>_2048.png)
import sys, cv2, numpy as np
from PIL import Image
from rembg import remove, new_session
D, M, names = sys.argv[1], sys.argv[2], sys.argv[3:]
ref = cv2.cvtColor(cv2.imread(f'{D}/src/depannage.png'), cv2.COLOR_BGR2HSV).astype(np.float32)
def blue_mask(h):  # OpenCV hue 0-180 ; blue ~ 95-125
    return ((h[...,0]>90)&(h[...,0]<130)&(h[...,1]>70)).astype(np.float32)
rm = blue_mask(ref)>0
R = [ref[...,i][rm] for i in range(3)]
def match(bgr):
    hsv = cv2.cvtColor(bgr, cv2.COLOR_BGR2HSV).astype(np.float32)
    m = blue_mask(hsv); mb = m>0
    out = hsv.copy()
    for i in range(3):
        c = hsv[...,i][mb]; mu,sd = c.mean(), c.std()+1e-3
        t = (hsv[...,i]-mu)/sd*R[i].std()+R[i].mean()
        if i==0: t = hsv[...,i] + (R[i].mean()-mu)   # hue: shift only
        out[...,i] = np.where(mb, t, hsv[...,i])
    out[...,0]=np.clip(out[...,0],0,179); out[...,1:]=np.clip(out[...,1:],0,255)
    res = cv2.cvtColor(out.astype(np.uint8), cv2.COLOR_HSV2BGR)
    w = cv2.GaussianBlur(m,(5,5),0)[...,None]
    return (res*w + bgr*(1-w)).astype(np.uint8)
sr = cv2.dnn_superres.DnnSuperResImpl_create(); sr.readModel(f'{M}/FSRCNN_x2.pb'); sr.setModel('fsrcnn',2)
ses = new_session('isnet-general-use')
from scipy.ndimage import binary_fill_holes
for n in names:
    fill = n.endswith(':fill'); n = n.split(':')[0]
    bgr = cv2.imread(f'{D}/src/{n}.png')
    if n!='depannage': bgr = match(bgr)
    a = np.array(remove(Image.fromarray(cv2.cvtColor(bgr,cv2.COLOR_BGR2RGB)), session=ses))[...,3]
    a[a<12]=0
    if fill:
        h = binary_fill_holes(a>20) & (a<250); a[h]=255
    big = sr.upsample(bgr)
    A = cv2.resize(a,(big.shape[1],big.shape[0]),interpolation=cv2.INTER_LANCZOS4); A[A<8]=0
    im = Image.fromarray(np.dstack([cv2.cvtColor(big,cv2.COLOR_BGR2RGB),A]),'RGBA'); im = im.crop(im.getbbox())
    S=2048; s=int(S*0.84)/max(im.size)
    im = im.resize((round(im.width*s),round(im.height*s)),Image.LANCZOS)
    c = Image.new('RGBA',(S,S),(0,0,0,0)); c.paste(im,((S-im.width)//2,(S-im.height)//2))
    c.save(f'{D}/out/{n}_2048.png',optimize=True); print('ok',n)

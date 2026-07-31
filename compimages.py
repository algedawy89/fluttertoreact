import os
from PIL import Image

# حدد مسار مجلد الصور الرئيسي لديك
input_dir = "assets/images"

# جودة الضغط (من 1 إلى 100)، 80 تعتبر ممتازة وتعطي حجماً صغيراً جداً بدون فقدان ملحوظ للجودة
QUALITY = 80

def compress_and_convert_images(directory):
    for root, dirs, files in os.walk(directory):
        for file in files:
            if file.lower().endswith(('.png', '.jpg', '.jpeg')):
                img_path = os.path.join(root, file)
                
                try:
                    with Image.open(img_path) as img:
                        # إنشاء مسار وحفظ الصورة بصيغة webp لضغط مذهل
                        base_name = os.path.splitext(file)[0]
                        output_path = os.path.join(root, f"{base_name}.webp")
                        
                        # حفظ الصورة بالصيغة الحديثة والضغط المحدد
                        img.save(output_path, "WEBP", quality=QUALITY)
                        print(f"تم ضغط وتحويل: {file} -> {base_name}.webp")
                        
                        # اختيارياً: إذا أردت حذف الصورة القديمة (PNG/JPG) بعد التأكد من التحويل
                        os.remove(img_path)
                        
                except Exception as e:
                    print(f"فشل معالجة الملف {file}: {e}")

if __name__ == "__main__":
    compress_and_convert_images(input_dir)
    print("تم الانتهاء من ضغط جميع الصور بنجاح!")
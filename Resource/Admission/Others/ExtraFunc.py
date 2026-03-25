import re
import os

from pythainlp.transliterate import romanize

def convert_to_english_name(text):
    # engine="royin" คือการถอดเสียงตามหลักราชบัณฑิตยสถาน
    # ผลลัพธ์ที่ได้จะเป็นตัวพิมพ์เล็กทั้งหมด เราจะใช้ .title() เพื่อให้ตัวแรกเป็นตัวใหญ่
    roman_text = romanize(text, engine="royin")
    return roman_text.title()

def sanitize_filename(name):
    return re.sub(r'[()\\/:*?"<>|]', '', name).strip()
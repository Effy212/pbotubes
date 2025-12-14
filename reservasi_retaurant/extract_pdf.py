import PyPDF2

pdf = open('c:\\Users\\asus\\Downloads\\Kelompok 8_Proposal TUBES PBO.pdf', 'rb')

reader = PyPDF2.PdfReader(pdf)

text = ''

for page in reader.pages:

    text += page.extract_text()

print(text)
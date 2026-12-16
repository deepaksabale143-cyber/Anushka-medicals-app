# अनुष्का मेडिकल – Android APK प्रोजेक्ट

## अॅपमध्ये काय आहे
- उत्पादन शोधणे आणि विभागानुसार पाहणे
- Admin PIN `1234` वापरून उत्पादन नाव, विभाग, किंमत व माहिती जोडणे / काढणे
- उत्पादन माहिती फोनमध्येच सेव्ह होते (localStorage)
- ग्राहक चौकशी WhatsApp क्रमांक 8208984810 वर पाठवणे

## APK कसे बनवायचे
1. या ZIP मधील सर्व फाइल्स GitHub repository च्या `main` branch मध्ये upload करा. `.github/workflows/build-apk.yml` हा path तसाच ठेवा.
2. GitHub मध्ये Actions → Build Anushka Medical APK → Run workflow निवडा.
3. Run यशस्वी झाल्यावर Artifacts मधून `anushka-medical-apk` ZIP डाउनलोड करा आणि त्यातील `app-debug.apk` install करा.

टीप: हा demo आहे. Admin PIN हा फक्त demo PIN आहे; सुरक्षित लॉगिन नाही. उत्पादने प्रत्येक फोनमध्ये वेगळी सेव्ह होतात; सर्व ग्राहकांना एकच यादी दिसण्यासाठी backend/database आवश्यक आहे. प्रत्यक्ष औषध ऑर्डरिंग सुरू करण्यापूर्वी pharmacist review, prescription handling, privacy, secure backend आणि कायदेशीर अनुपालन तयार करा.

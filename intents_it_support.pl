%% ============================================================
%%  IT SUPPORT CHATBOT - KNOWLEDGE BASE (Prolog facts)
%% ============================================================
%%  This file replaces intents_it_support_styled.json.
%%  It only contains FACTS (no logic). Each fact is on ONE line.
%%
%%  There are 4 kinds of facts:
%%
%%    intent(Name).
%%        -> declares an intent (a "topic" the bot knows).
%%           The ORDER of these lines is kept by the bot.
%%
%%    example(Name, "text").
%%        -> a sample sentence a user might type for that intent.
%%           (English, French, Arabic and Algerian Latin all mixed)
%%
%%    response(Name, Lang, "text").
%%        -> a possible answer. Lang is en, fr or ar.
%%           If a language has no answer, the bot uses English.
%%           Answers can contain HTML (<b>, <br>, <a href=...>).
%%
%%    context(Name, 'Label').
%%        -> the old "context out" tag from the JSON file.
%%
%%  Rules for writing text:
%%    - Text goes between double quotes "like this".
%%    - To write a double quote INSIDE the text, use \"
%%    - Lines starting with % are comments (ignored).
%%    - Every fact ends with a dot.
%%
%%  Note: the empty JSON fields (extension, entityType, entities)
%%  were never used by the bot, so they are not copied here.
%% ============================================================


%% ------------------------------------------------------------
%%  1. GREETING - the user says hello
%% ------------------------------------------------------------
intent(greeting).
context(greeting, 'GreetingUserRequest').

example(greeting, "Hi").
example(greeting, "Hy").
example(greeting, "How are you?").
example(greeting, "Is anyone there?").
example(greeting, "Hello").
example(greeting, "Good day").
example(greeting, "What's up").
example(greeting, "how are ya").
example(greeting, "heyy").
example(greeting, "whatsup").
example(greeting, "Good morning").
example(greeting, "Good afternoon").
example(greeting, "Good evening").
example(greeting, "hey").
example(greeting, "bonjour").
example(greeting, "salut").
example(greeting, "bonsoir").
example(greeting, "coucou").
example(greeting, "ca va").
example(greeting, "مرحبا").
example(greeting, "السلام عليكم").
example(greeting, "اهلا").
example(greeting, "صباح الخير").
example(greeting, "مساء الخير").
example(greeting, "  الحال").
example(greeting, "salam").
example(greeting, "slm").
example(greeting, "wach rak").
example(greeting, "ahlan").

response(greeting, en, "👋 <b>Hello!</b><br>I'm your IT support assistant. How can I help you today?").
response(greeting, en, "😊 <b>Good to see you again!</b><br>What IT problem can I help you with?").
response(greeting, en, "👋 <b>Hi there!</b><br>Tell me about your IT problem and I'll try to fix it.").
response(greeting, fr, "👋 <b>Bonjour !</b><br>Je suis votre assistant de support informatique. Comment puis-je vous aider ?").
response(greeting, ar, "👋 <b>مرحبا!</b><br>أنا مساعد الدعم التقني. كيف يمكنني مساعدتك؟").


%% ------------------------------------------------------------
%%  2. GOODBYE - the user leaves
%% ------------------------------------------------------------
intent(goodbye).
context(goodbye, 'LeavingUserRequest').

example(goodbye, "cya").
example(goodbye, "see you").
example(goodbye, "bye bye").
example(goodbye, "See you later").
example(goodbye, "Goodbye").
example(goodbye, "I am Leaving").
example(goodbye, "Bye").
example(goodbye, "Have a Good day").
example(goodbye, "talk to you later").
example(goodbye, "ttyl").
example(goodbye, "i got to go").
example(goodbye, "gtg").
example(goodbye, "au revoir").
example(goodbye, "a bientot").
example(goodbye, "a demain").
example(goodbye, "مع السلامة").
example(goodbye, "الى اللقاء").
example(goodbye, "بالسلامة").
example(goodbye, "beslama").
example(goodbye, "باي باي").

response(goodbye, en, "👋 <b>Goodbye!</b><br>Have a great day.").
response(goodbye, en, "😢 <b>Sad to see you go.</b><br>Come back anytime you need IT help.").
response(goodbye, en, "🙌 <b>Talk to you later!</b>").
response(goodbye, fr, "👋 <b>Au revoir !</b><br>Bonne journée.").
response(goodbye, ar, "👋 <b>مع السلامة!</b><br>أتمنى لك يوما سعيدا.").


%% ------------------------------------------------------------
%%  3. CREATOR - who made the bot
%% ------------------------------------------------------------
intent(creator).
context(creator, 'AskingCreator').

example(creator, "what is the name of your developers").
example(creator, "what is the name of your creators").
example(creator, "who created you").
example(creator, "your developers").
example(creator, "your creators").
example(creator, "who are your developers").
example(creator, "developers").
example(creator, "you are made by").
example(creator, "who made you").
example(creator, "who designed you").
example(creator, "creators").
example(creator, "who built you").
example(creator, "who developed you").
example(creator, "who programmed you").
example(creator, "who coded you").
example(creator, "qui t'a cree").
example(creator, "شكون صنعك").
example(creator, "من صنعك").

response(creator, en, "👨‍💻 <b>Created by:</b> Abdallah Meriem").


%% ------------------------------------------------------------
%%  4. NAME - the user asks who the bot is
%% ------------------------------------------------------------
intent(name).
context(name, 'AskingMyName').

example(name, "name").
example(name, "your name").
example(name, "do you have a name").
example(name, "what are you called").
example(name, "what is your name").
example(name, "what should I call you").
example(name, "whats your name?").
example(name, "what are you").
example(name, "who are you").
example(name, "who is this").
example(name, "what am i chatting to").
example(name, "who am i talking to").
example(name, "quel est ton nom").
example(name, "qui es tu").
example(name, "ما اسمك").
example(name, "من انت").

response(name, en, "🤖 <b>I'm your IT Engineer bot!</b><br>I help with IT problems at your university.").
response(name, en, "🛠️ <b>I'm your IT support chatbot.</b><br>Ask me about Wi-Fi, passwords, printers and more.").


%% ------------------------------------------------------------
%%  5. TASK - what can the bot do
%% ------------------------------------------------------------
intent(task).
context(task, 'Task').

example(task, "what can you do").
example(task, "what are the thing you can do").
example(task, "things you can do").
example(task, "what can u do for me").
example(task, "how u can help me").
example(task, "why i should use you").
example(task, "que peux tu faire").
example(task, "ماذا تستطيع ان تفعل").

response(task, en, "💡 <b>I can help you with:</b><br>📶 Wi-Fi and internet<br>🔑 Passwords and logins<br>📧 University email<br>🖨️ Printers and scanners<br>💻 Slow or broken computers<br>📦 Software and viruses<br><br>Just describe your problem!").


%% ------------------------------------------------------------
%%  6. CONTACT - how to reach IT support or the creator
%% ------------------------------------------------------------
intent(contact).
context(contact, 'ContactRequest').

example(contact, "more info").
example(contact, "contact info").
example(contact, "how to contact support").
example(contact, "contact email").
example(contact, "What is your contact email").
example(contact, "Contact email?").
example(contact, "how to contact your creator").
example(contact, "how can i contact you").
example(contact, "Can i get your email").
example(contact, "email").
example(contact, "contact").
example(contact, "talk to a human").
example(contact, "speak to an technician").

response(contact, en, "📞 <b>Contact IT support</b><br>✉️ <a href=\"mailto:ead.fsei@univ-mosta.dz\">ead.fsei@univ-mosta.dz</a><br><br>👨‍💻 <b>Bot creator:</b> <a href=\"mailto:abdallahmeriem2606@gmail.com\">abdallahmeriem2606@gmail.com</a>").


%% ------------------------------------------------------------
%%  7. WIFI - internet and network problems
%% ------------------------------------------------------------
intent(wifi).
context(wifi, 'WifiIssue').

example(wifi, "wifi not working").
example(wifi, "can't connect to wifi").
example(wifi, "no internet").
example(wifi, "internet is slow").
example(wifi, "how to connect to campus wifi").
example(wifi, "wifi password").
example(wifi, "network problem").
example(wifi, "internet connection problem").
example(wifi, "wifi keeps disconnecting").
example(wifi, "eduroam").
example(wifi, "no network").
example(wifi, "le wifi ne marche pas").
example(wifi, "je n'arrive pas a me connecter au wifi").
example(wifi, "pas de connexion internet").
example(wifi, "internet est lent").
example(wifi, "probleme de connexion wifi").
example(wifi, "الويفي").
example(wifi, "الويفي مشي خدام").
example(wifi, "الواي فاي لا يعمل").
example(wifi, "لا يوجد انترنت").
example(wifi, "لا استطيع الاتصال بالواي فاي").
example(wifi, "الانترنت بطيء").
example(wifi, "مشكل في الانترنت").
example(wifi, "الواي فاي ما يخدمش").
example(wifi, "الانترنت ما تخدمش").
example(wifi, "الانترنت ثقيلة").
example(wifi, "wifi ma ykhdemch").
example(wifi, "l'internet ma ykhdemch").
example(wifi, "l'internet thqil").

response(wifi, en, "📶 <b>Wi-Fi troubleshooting</b><br><br>1️⃣ Turn Wi-Fi off and on<br>2️⃣ Forget the network and reconnect<br>3️⃣ Restart your device<br>4️⃣ Check your login and password<br><br>❗ Still not working? Contact IT support: <a href=\"mailto:ead.fsei@univ-mosta.dz\">ead.fsei@univ-mosta.dz</a>").
response(wifi, en, "📶 <b>Campus Wi-Fi</b><br><br>Connect using your <b>university account</b>.<br>Not sure about the network details? Ask IT support.").
response(wifi, fr, "📶 <b>Problème de Wi-Fi</b><br><br>1️⃣ Désactivez puis réactivez le Wi-Fi<br>2️⃣ Oubliez le réseau et reconnectez-vous<br>3️⃣ Redémarrez votre appareil<br>4️⃣ Vérifiez votre identifiant et votre mot de passe<br><br>❗ Toujours bloqué ? Contactez le support : <a href=\"mailto:ead.fsei@univ-mosta.dz\">ead.fsei@univ-mosta.dz</a>").
response(wifi, ar, "📶 <b>مشكلة الواي فاي</b><br><br>1️⃣ أوقف الواي فاي ثم شغله من جديد<br>2️⃣ انسَ الشبكة ثم أعد الاتصال بها<br>3️⃣ أعد تشغيل جهازك<br>4️⃣ تحقق من اسم المستخدم وكلمة المرور<br><br>❗ ما زالت المشكلة؟ تواصل مع الدعم التقني: <a href=\"mailto:ead.fsei@univ-mosta.dz\">ead.fsei@univ-mosta.dz</a>").


%% ------------------------------------------------------------
%%  8. PASSWORD - forgotten password, locked account, login
%% ------------------------------------------------------------
intent(password).
context(password, 'PasswordIssue').

example(password, "forgot password").
example(password, "reset my password").
example(password, "change password").
example(password, "can't log in").
example(password, "cannot login").
example(password, "account locked").
example(password, "my account is locked").
example(password, "wrong password").
example(password, "password expired").
example(password, "login problem").
example(password, "password reset").
example(password, "j'ai oublie mon mot de passe").
example(password, "reinitialiser mon mot de passe").
example(password, "je ne peux pas me connecter").
example(password, "mon compte est bloque").
example(password, "mot de passe incorrect").
example(password, "نسيت كلمة السر").
example(password, "نسيت كلمة المرور").
example(password, "اعادة تعيين كلمة المرور").
example(password, "حسابي مغلق").
example(password, "لا استطيع تسجيل الدخول").
example(password, "ما نقدرش ندخل لحسابي").
example(password, "nsit mot de passe").
example(password, "nsit lmot de passe").
example(password, "compte mte3i bloque").

response(password, en, "🔑 <b>Reset your password</b><br><br>1️⃣ Open the login page<br>2️⃣ Click <b>'Forgot password'</b><br>3️⃣ Follow the instructions<br><br>🔒 Account locked or reset not working? Contact IT support with your <b>student/staff ID</b>.").
response(password, fr, "🔑 <b>Réinitialiser votre mot de passe</b><br><br>1️⃣ Ouvrez la page de connexion<br>2️⃣ Cliquez sur <b>« Mot de passe oublié »</b><br>3️⃣ Suivez les instructions<br><br>🔒 Compte bloqué ? Contactez le support avec votre <b>numéro d'étudiant</b>.").
response(password, ar, "🔑 <b>إعادة تعيين كلمة المرور</b><br><br>1️⃣ افتح صفحة تسجيل الدخول<br>2️⃣ اضغط على <b>«نسيت كلمة المرور»</b><br>3️⃣ اتبع التعليمات<br><br>🔒 الحساب مغلق؟ تواصل مع الدعم التقني مع <b>رقم الطالب</b>.").


%% ------------------------------------------------------------
%%  9. UNIVERSITY_EMAIL - mailbox problems
%% ------------------------------------------------------------
intent(university_email).
context(university_email, 'EmailIssue').

example(university_email, "email not working").
example(university_email, "can't access my university email").
example(university_email, "how to set up university email").
example(university_email, "email storage full").
example(university_email, "can't send email").
example(university_email, "not receiving emails").
example(university_email, "outlook problem").
example(university_email, "mailbox full").
example(university_email, "webmail").
example(university_email, "mon email ne marche pas").
example(university_email, "je n'arrive pas a acceder a mon email universitaire").
example(university_email, "boite mail pleine").
example(university_email, "je ne recois pas les emails").
example(university_email, "البريد الالكتروني لا يعمل").
example(university_email, "لا استطيع الدخول الى بريدي الجامعي").
example(university_email, "صندوق البريد ممتلئ").
example(university_email, "l'email ma ykhdemch").

response(university_email, en, "📧 <b>Email troubleshooting</b><br><br>1️⃣ Check your internet connection<br>2️⃣ Sign in with your <b>full university email address</b><br>3️⃣ Mailbox full? Delete old messages and empty the trash<br><br>❗ Still a problem? Contact IT support.").
response(university_email, fr, "📧 <b>Problème de messagerie</b><br><br>1️⃣ Vérifiez votre connexion internet<br>2️⃣ Connectez-vous avec votre <b>adresse e-mail universitaire complète</b><br>3️⃣ Boîte pleine ? Supprimez les anciens messages<br><br>❗ Toujours un problème ? Contactez le support.").
response(university_email, ar, "📧 <b>مشكلة البريد الإلكتروني</b><br><br>1️⃣ تحقق من اتصالك بالانترنت<br>2️⃣ سجّل الدخول بـ <b>عنوان بريدك الجامعي كاملا</b><br>3️⃣ الصندوق ممتلئ؟ احذف الرسائل القديمة<br><br>❗ ما زالت المشكلة؟ تواصل مع الدعم التقني.").


%% ------------------------------------------------------------
%%  10. PRINTER - printing and scanning
%% ------------------------------------------------------------
intent(printer).
context(printer, 'PrinterIssue').

example(printer, "printer not working").
example(printer, "can't print").
example(printer, "how to print").
example(printer, "printer offline").
example(printer, "printer jammed").
example(printer, "printer out of paper").
example(printer, "print job stuck").
example(printer, "scanner not working").
example(printer, "how to scan").
example(printer, "l'imprimante ne marche pas").
example(printer, "comment imprimer").
example(printer, "imprimante bloquee papier coince").
example(printer, "الطابعة لا تعمل").
example(printer, " اطبع").
example(printer, "الطابعة معطلة").
example(printer, "l'imprimante ma tkhdemch").

response(printer, en, "🖨️ <b>Printer troubleshooting</b><br><br>1️⃣ Make sure the printer is on<br>2️⃣ Check that it has paper<br>3️⃣ Cancel the stuck print job and try again<br><br>❗ No response? Report it to IT support with the <b>printer name or location</b>.").
response(printer, fr, "🖨️ <b>Problème d'imprimante</b><br><br>1️⃣ Vérifiez que l'imprimante est allumée<br>2️⃣ Vérifiez qu'il y a du papier<br>3️⃣ Annulez le travail bloqué et réessayez<br><br>❗ Pas de réponse ? Signalez-le au support avec le <b>nom ou l'emplacement</b> de l'imprimante.").
response(printer, ar, "🖨️ <b>مشكلة الطابعة</b><br><br>1️⃣ تأكد أن الطابعة تعمل<br>2️⃣ تأكد من وجود ورق<br>3️⃣ ألغِ مهمة الطباعة العالقة وحاول من جديد<br><br>❗ لا استجابة؟ أبلغ الدعم التقني مع <b>اسم الطابعة أو مكانها</b>.").


%% ------------------------------------------------------------
%%  11. SLOW_COMPUTER - slow, freezing or crashing computers
%% ------------------------------------------------------------
intent(slow_computer).
context(slow_computer, 'SlowComputer').

example(slow_computer, "my computer is slow").
example(slow_computer, "pc is slow").
example(slow_computer, "laptop is slow").
example(slow_computer, "computer freezing").
example(slow_computer, "computer keeps crashing").
example(slow_computer, "computer won't start").
example(slow_computer, "pc not booting").
example(slow_computer, "blue screen").
example(slow_computer, "computer hangs").
example(slow_computer, "laptop overheating").
example(slow_computer, "mon ordinateur est lent").
example(slow_computer, "l'ordinateur plante").
example(slow_computer, "mon pc est lent").
example(slow_computer, "ordinateur bloque").
example(slow_computer, "الحاسوب بطيء").
example(slow_computer, "الحاسوب يتجمد").
example(slow_computer, "الكمبيوتر بطيء").
example(slow_computer, "الحاسوب يتعطل").

response(slow_computer, en, "💻 <b>Slow or frozen computer</b><br><br>1️⃣ Restart the computer<br>2️⃣ Close programs you don't use<br>3️⃣ Check that you have free disk space<br><br>🔧 Still freezing, crashing or won't start? Contact IT support so a technician can check it.").


%% ------------------------------------------------------------
%%  12. SOFTWARE - installing or fixing programs
%% ------------------------------------------------------------
intent(software).
context(software, 'SoftwareIssue').

example(software, "install software").
example(software, "how to install a program").
example(software, "need software installed").
example(software, "software license").
example(software, "microsoft office").
example(software, "how to get office").
example(software, "install antivirus").
example(software, "software not opening").
example(software, "application crashes").
example(software, "update software").
example(software, "request software").

response(software, en, "📦 <b>Software help</b><br><br>🆕 <b>Need software installed?</b><br>Contact IT support with the software name and what you need it for.<br><br>🐞 <b>Program won't open?</b><br>Restart your computer and reinstall it. If that fails, contact IT support.").


%% ------------------------------------------------------------
%%  13. VIRUS - malware, phishing, security problems
%% ------------------------------------------------------------
intent(virus).
context(virus, 'SecurityIssue').

example(virus, "my computer has a virus").
example(virus, "virus").
example(virus, "فيروس").
example(virus, "تم تهكير حاسوبي").
example(virus, "malware").
example(virus, "suspicious email").
example(virus, "phishing").
example(virus, "pop-ups keep appearing").
example(virus, "computer hacked").
example(virus, "ransomware").
example(virus, "security warning").

response(virus, en, "🛡️ <b>Possible virus or security problem</b><br><br>1️⃣ Disconnect from the network<br>2️⃣ Don't click suspicious links or open attachments<br>3️⃣ Run a full antivirus scan<br>4️⃣ Report it to IT support right away<br><br>⚠️ Entered your password on a suspicious page? <b>Change it immediately.</b>").


%% ------------------------------------------------------------
%%  14. VPN_REMOTE - VPN and access from home
%% ------------------------------------------------------------
intent(vpn_remote).
context(vpn_remote, 'VPNIssue').

example(vpn_remote, "vpn").
example(vpn_remote, "how to use vpn").
example(vpn_remote, "vpn not connecting").
example(vpn_remote, "remote access").
example(vpn_remote, "access from home").
example(vpn_remote, "connect to university network from home").
example(vpn_remote, "remote desktop").

response(vpn_remote, en, "🌐 <b>VPN and remote access</b><br><br>1️⃣ Make sure your internet works<br>2️⃣ Reconnect to the VPN with your <b>university account</b><br><br>❗ Still not connecting, or need remote access set up? Contact IT support.").


%% ------------------------------------------------------------
%%  15. LAB_HARDWARE - keyboard, projector, USB, sound...
%% ------------------------------------------------------------
intent(lab_hardware).
context(lab_hardware, 'HardwareIssue').

example(lab_hardware, "lab computer not working").
example(lab_hardware, "projector not working").
example(lab_hardware, "keyboard not working").
example(lab_hardware, "mouse not working").
example(lab_hardware, "monitor no signal").
example(lab_hardware, "no sound").
example(lab_hardware, "headphones not working").
example(lab_hardware, "usb not detected").
example(lab_hardware, "webcam not working").
example(lab_hardware, "microphone not working").
example(lab_hardware, "screen is black").

response(lab_hardware, en, "🖥️ <b>Hardware troubleshooting</b><br><br>1️⃣ Check that all cables are plugged in<br>2️⃣ Restart the device<br>3️⃣ USB, webcam or audio? Try another port or reconnect it<br><br>❗ Still not working? Tell IT support the <b>room</b> and the <b>device number</b>.").


%% ------------------------------------------------------------
%%  16. ONLINE_PLATFORM - Moodle, Teams, Zoom...
%% ------------------------------------------------------------
intent(online_platform).
context(online_platform, 'OnlinePlatformIssue').

example(online_platform, "can't access moodle").
example(online_platform, "can't access progress").
example(online_platform, "online platform not working").
example(online_platform, "elearning problem").
example(online_platform, "can't submit assignment online").
example(online_platform, "teams not working").
example(online_platform, "zoom problem").
example(online_platform, "online class link not working").
example(online_platform, "can't join online class").
example(online_platform, "عندي مشكل في مودل").
example(online_platform, " بروقراس").

response(online_platform, en, "🎓 <b>Online platform problem</b><br><br>1️⃣ Check your internet connection<br>2️⃣ Clear your browser cache and try again<br>3️⃣ Try a different browser<br><br>📸 Still can't get in? Contact IT support with a <b>screenshot of the error</b>.").


%% ------------------------------------------------------------
%%  17. REPORT_ISSUE - the advice did not work, open a ticket
%% ------------------------------------------------------------
intent(report_issue).
context(report_issue, 'ReportIssue').

example(report_issue, "report a problem").
example(report_issue, "create a ticket").
example(report_issue, "submit a ticket").
example(report_issue, "I need technician").
example(report_issue, "my problem is not solved").
example(report_issue, "this didn't work").
example(report_issue, "still not working").
example(report_issue, "I need more help").
example(report_issue, "escalate").


response(report_issue, en, "🎫 <b>Sorry that didn't solve it!</b><br><br>Email IT support: <a href=\"mailto:ead.fsei@univ-mosta.dz\">ead.fsei@univ-mosta.dz</a><br><br>Please include:<br>👤 Your name and ID<br>📍 Your location<br>📝 A description of the problem<br>📸 A screenshot, if possible").


%% ------------------------------------------------------------
%%  18. SUPPORT_HOURS - opening hours of the IT office
%% ------------------------------------------------------------
intent(support_hours).
context(support_hours, 'SupportHours').

example(support_hours, "when is IT support open").
example(support_hours, "support hours").
example(support_hours, "when can I visit IT office").
example(support_hours, "IT office hours").
example(support_hours, "where is IT support").
example(support_hours, "IT help desk").
example(support_hours, "horaires du support informatique").
example(support_hours, "quand le service informatique est ouvert").
example(support_hours, "متى يفتح مكتب الدعم").
example(support_hours, "اوقات عمل الدعم الفني").

response(support_hours, en, "🕗 <b>IT support hours</b><br>Saturday – Thursday<br>8:00 AM – 6:00 PM").
response(support_hours, fr, "🕗 <b>Horaires du support informatique</b><br>Samedi – Jeudi<br>8h00 – 18h00").
response(support_hours, ar, "🕗 <b>أوقات عمل الدعم التقني</b><br>من السبت إلى الخميس<br>8:00 صباحا – 6:00 مساء").


%% ------------------------------------------------------------
%%  19. RANDOM - personal / off-topic chat
%% ------------------------------------------------------------
intent(random).
context(random, 'Inappropriate').

example(random, "I love you").
example(random, "Will you marry me").
example(random, "Do you love me").

response(random, en, "😅 I'm not programmed for that.<br>Please ask me an <b>IT-related</b> question.").


%% ------------------------------------------------------------
%%  20. SWEAR - bad language
%% ------------------------------------------------------------
intent(swear).
context(swear, 'InappropriateSwearWords').

example(swear, "fuck").
example(swear, "bitch").
example(swear, "shut up").
example(swear, "hell").
example(swear, "stupid").
example(swear, "idiot").
example(swear, "dumb ass").
example(swear, "asshole").
example(swear, "fucker").

response(swear, en, "🚫 <b>Please use appropriate language.</b>").
response(swear, en, "🙏 Maintaining decency would be appreciated.").


%% ------------------------------------------------------------
%%  21. SALUTATION - thanks and short acknowledgements
%% ------------------------------------------------------------
intent(salutation).
context(salutation, 'Salutation').

example(salutation, "okk").
example(salutation, "okie").
example(salutation, "nice work").
example(salutation, "well done").
example(salutation, "good job").
example(salutation, "thanks for the help").
example(salutation, "Thank You").
example(salutation, "its ok").
example(salutation, "Thanks").
example(salutation, "Good work").
example(salutation, "k").
example(salutation, "ok").
example(salutation, "okay").
example(salutation, "merci").
example(salutation, "merci beaucoup").
example(salutation, "d'accord").
example(salutation, "ok merci").
example(salutation, "شكرا").
example(salutation, "شكرا جزيلا").
example(salutation, "بارك الله فيك").
example(salutation, "يعطيك الصحة").
example(salutation, "saha").
example(salutation, "barak allah fik").

response(salutation, en, "😊 <b>Glad I could help!</b><br>Anything else I can do for you?").
response(salutation, en, "🙌 <b>You're welcome!</b><br>Need help with anything else?").
response(salutation, fr, "😊 <b>Avec plaisir !</b><br>Puis-je faire autre chose pour vous ?").
response(salutation, ar, "😊 <b>عفوا، يسعدني ذلك!</b><br>هل هناك شيء آخر يمكنني فعله لك؟").


%% ------------------------------------------------------------
%%  22. HELP_GENERAL - "I have a problem" without details
%% ------------------------------------------------------------
intent(help_general).
context(help_general, 'GeneralHelp').

example(help_general, "help").
example(help_general, "I need help").
example(help_general, "help me").
example(help_general, "I have a problem").
example(help_general, "I have an issue").
example(help_general, "something is wrong").
example(help_general, "there is a problem").
example(help_general, "not working").
example(help_general, "it is not working").
example(help_general, "j'ai un probleme").
example(help_general, "aidez moi").
example(help_general, "besoin d'aide").
example(help_general, "ca ne marche pas").
example(help_general, "لدي مشكلة").
example(help_general, "ساعدني").
example(help_general, "احتاج مساعدة").
example(help_general, "لا يعمل").
example(help_general, "3andi mochkil").
example(help_general, "3awnouni").
example(help_general, "لدي مشكل").
example(help_general, "عندي مشكل").
example(help_general, "عندي مشكلة").
example(help_general, "واجهت مشكلة").

response(help_general, en, "🤔 <b>Sure, I can help!</b><br>What kind of problem do you have?<br>📶 Wi-Fi · 🔑 Password · 📧 Email · 🖨️ Printer · 💻 Slow computer · 📦 Software").
response(help_general, fr, "🤔 <b>Bien sûr, je peux vous aider !</b><br>Quel type de problème avez-vous ?<br>📶 Wi-Fi · 🔑 Mot de passe · 📧 E-mail · 🖨️ Imprimante · 💻 Ordinateur lent · 📦 Logiciel").
response(help_general, ar, "🤔 <b>بالتأكيد، يسعدني مساعدتك!</b><br>ما نوع المشكلة؟<br>📶 واي فاي · 🔑 كلمة المرور · 📧 بريد إلكتروني · 🖨️ طابعة · 💻 حاسوب بطيء · 📦 برامج").


%% ------------------------------------------------------------
%%  23. POSITIVE_FEEDBACK - "it works now", "no problem"
%% ------------------------------------------------------------
intent(positive_feedback).
context(positive_feedback, 'PositiveFeedback').

example(positive_feedback, "it works now").
example(positive_feedback, "it is working now").
example(positive_feedback, "works perfectly").
example(positive_feedback, "everything works fine").
example(positive_feedback, "problem solved").
example(positive_feedback, "problem fixed").
example(positive_feedback, "all good").
example(positive_feedback, "no problem").
example(positive_feedback, "I don't have any problem").
example(positive_feedback, "I have no problem").
example(positive_feedback, "my wifi works perfectly").
example(positive_feedback, "wifi is working fine").
example(positive_feedback, "it is fixed").
example(positive_feedback, "ca marche maintenant").
example(positive_feedback, "probleme resolu").
example(positive_feedback, "tout va bien").
example(positive_feedback, "pas de probleme").
example(positive_feedback, "يعمل الان").
example(positive_feedback, "تم حل المشكلة").
example(positive_feedback, "كل شيء بخير").
example(positive_feedback, "لا توجد مشكلة").
example(positive_feedback, "ليس لدي مشكل").
example(positive_feedback, "ليس لدي مشكلة").
example(positive_feedback, "ما عندي مشكل").
example(positive_feedback, "الويفي يعمل جيدا").
example(positive_feedback, "الانترنت تعمل جيدا").
example(positive_feedback, "كل شيء يعمل جيدا").
example(positive_feedback, "يعمل جيدا").

response(positive_feedback, en, "😊 <b>Great, glad to hear that!</b><br>Let me know if you need anything else.").
response(positive_feedback, fr, "😊 <b>Super, content de l'apprendre !</b><br>Dites-moi si vous avez besoin d'autre chose.").
response(positive_feedback, ar, "😊 <b>رائع، سعيد بسماع ذلك!</b><br>أخبرني إن احتجت أي شيء آخر.").


%% ------------------------------------------------------------
%%  24. OUT_OF_SCOPE - questions that are NOT about IT
%% ------------------------------------------------------------
intent(out_of_scope).
context(out_of_scope, 'OutOfScope').

example(out_of_scope, "when is the next exam").
example(out_of_scope, "exam schedule").
example(out_of_scope, "how much is the tuition fee").
example(out_of_scope, "tuition fees").
example(out_of_scope, "where can I eat on campus").
example(out_of_scope, "canteen menu").
example(out_of_scope, "bus schedule").
example(out_of_scope, "how do I get a job").
example(out_of_scope, "job offers").
example(out_of_scope, "scholarship").
example(out_of_scope, "what is the weather").
example(out_of_scope, "tell me a joke").
example(out_of_scope, "capital of France").
example(out_of_scope, "library opening hours").
example(out_of_scope, "course registration").
example(out_of_scope, "football match").
example(out_of_scope, "quand est l'examen").
example(out_of_scope, "frais de scolarite").
example(out_of_scope, "ou manger sur le campus").
example(out_of_scope, "menu de la cantine").
example(out_of_scope, "bourse").
example(out_of_scope, "متى الامتحان").
example(out_of_scope, "رسوم التسجيل").
example(out_of_scope, "اين يمكنني الاكل في الحرم الجامعي").
example(out_of_scope, "المنحة").
example(out_of_scope, "كيف احصل على عمل").
example(out_of_scope, "كيف احصل على وظيفة").
example(out_of_scope, "ابحث عن عمل").
example(out_of_scope, "عروض العمل").
example(out_of_scope, "comment trouver un emploi").
example(out_of_scope, "offres d'emploi").

response(out_of_scope, en, "🎓 <b>That's outside IT support.</b><br>I only help with IT problems. For other questions, please contact the right university office.").
response(out_of_scope, fr, "🎓 <b>Ceci n'est pas du support informatique.</b><br>Je n'aide que pour les problèmes informatiques. Pour le reste, contactez le bon service de l'université.").
response(out_of_scope, ar, "🎓 <b>هذا خارج نطاق الدعم التقني.</b><br>أنا أساعد في المشاكل التقنية فقط. للأمور الأخرى تواصل مع المصلحة المناسبة في الجامعة.").
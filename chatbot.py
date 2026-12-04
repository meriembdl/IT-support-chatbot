import difflib
import os
import random
import re
import unicodedata
import spacy
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.metrics.pairwise import cosine_similarity
from prolog_loader import load_intents
# load the English language model from spaCy (used for lemmatization of English words)
nlp = spacy.load("en_core_web_sm", disable=["parser", "ner"])

# --- Load the JSON file (UTF-8 is needed for Arabic and accents) ---
path = os.path.join(os.path.dirname(__file__), "intents_it_support.pl")
intents = load_intents(path)

# --- Build the lists ---
questions = []        # every example question (in ALL languages)
answers = []          # for each example: its answers in each language
intent_names = []     # the intent of each example

for name, info in intents.items():
    replies = {"en": info["en"], "fr": info["fr"], "ar": info["ar"]}   # missing translation -> empty list -> English is used
    for text in info["text"]:
        questions.append(text)
        answers.append(replies)
        intent_names.append(name)

# --- Stop words: very common words that carry no meaning (English, French, Arabic) ---
stop_words = {
    # English
    "be", "the", "a", "an", "is", "are", "to", "of", "and", "in", "at", "my", "me", "i", "it",
    "this", "that", "for", "with", "what", "when", "where", "why", "whats",
    # French (we KEEP "pas" and "ne": they are negations)
    "le", "la", "les", "un", "une", "des", "du", "de", "et", "est", "je", "mon", "ma", "mes",
    "ai", "ce", "cette", "sur", "dans", "pour", "ton", "tu",
    # Arabic
    "في", "من", "على", "الى", "انا", "عن", "هل", "ان", "هذا", "هذه",
}

# --- Step 1: clean the text (works for English, French and Arabic) ---
def normalize(text):
    text = text.lower()
    text = unicodedata.normalize("NFKD", text)                       # split letters from accents
    text = "".join(c for c in text if not unicodedata.combining(c))  # remove accents: é -> e, Arabic diacritics
    text = text.replace("ـ", "")                                # Arabic tatweel (ـ)
    text = re.sub("[إأآ]", "ا", text).replace("ى", "ي").replace("ة", "ه")   # unify Arabic letter forms
    text = text.replace("’", "'")
    text = re.sub(r"\b[ljdnmstc]'", "", text)                        # French: l'internet -> internet, j'ai -> ai
    text = text.replace("can't", "cannot").replace("won't", "cannot")
    text = re.sub(r"(.)\1{2,}", r"\1\1", text)                       # hellooo -> helloo
    text = re.sub(r"n't\b", " not", text)                            # doesn't -> does not
    text = re.sub(r"(?<=[a-z])[-.](?=[a-z])", "", text)              # wi-fi -> wifi, w.i.f.i -> wifi
    text = re.sub(r"[^\w\s]|_", " ", text)                           # remove punctuation, emojis (keeps all letters)
    return text

# The vocabulary = all words that appear in our example questions
vocabulary = set()
for q in questions:
    vocabulary.update(normalize(q).split())

# --- Step 2: spelling correction ---
def correct_spelling(word):
    if word in vocabulary or len(word) <= 2:
        return word
    close = difflib.get_close_matches(word, vocabulary, n=1, cutoff=0.8)
    return close[0] if close else word

def preprocess(text):
    words = normalize(text).split()
    words = [correct_spelling(w) for w in words]
    doc = nlp(" ".join(words))                               # lemmatization (helps English; others stay as they are)
    lemmas = [t.lemma_.lower() for t in doc]
    lemmas = [w for w in lemmas if w not in stop_words]
    return " ".join(lemmas)

# --- TF-IDF ---
vectorizer = TfidfVectorizer(preprocessor=preprocess, ngram_range=(1, 2), token_pattern=r"(?u)\b\w+\b")
question_vectors = vectorizer.fit_transform(questions)

THRESHOLD = 0.3

# --- Language detection (simple and explainable) ---
# Arabic letters -> Arabic. Known French / Algerian-Latin words -> French. Otherwise English.
FRENCH_WORDS = {"le", "la", "les", "je", "mon", "ma", "mes", "pas", "ne", "est", "pour", "comment", "pourquoi",
                "mot", "passe", "oublie", "marche", "probleme", "bonjour", "salut", "merci", "imprimante",
                "connexion", "compte", "ordinateur", "besoin", "aide", "aidez", "quand", "ou", "sur",
                "bloque", "nsit", "lmot", "kifach", "wach", "khdem", "ykhdemch", "tkhdemch", "mochkil", "salam", "slm"}

def detect_language(text):
    if re.search(r"[؀-ۿ]", text):
        return "ar"
    words = set(normalize(text).split())
    return "fr" if words & FRENCH_WORDS else "en"

# --- Texts the bot writes itself, in each language ---
LABELS = {
    "en": {"wifi": "Wi-Fi / internet", "password": "your account or password", "university_email": "your university email",
           "printer": "printing", "slow_computer": "a slow computer", "software": "software",
           "virus": "a virus or security problem", "vpn_remote": "VPN or remote access",
           "lab_hardware": "hardware (keyboard, projector...)", "online_platform": "the online platform"},
    "fr": {"wifi": "le Wi-Fi / internet", "password": "votre compte ou mot de passe", "university_email": "votre e-mail universitaire",
           "printer": "l'impression", "slow_computer": "un ordinateur lent", "software": "un logiciel",
           "virus": "un virus ou un problème de sécurité", "vpn_remote": "le VPN ou l'accès à distance",
           "lab_hardware": "le matériel (clavier, projecteur...)", "online_platform": "la plateforme en ligne"},
    "ar": {"wifi": "الواي فاي / الانترنت", "password": "الحساب أو كلمة المرور", "university_email": "البريد الجامعي",
           "printer": "الطباعة", "slow_computer": "حاسوب بطيء", "software": "البرامج",
           "virus": "فيروس أو مشكلة أمنية", "vpn_remote": "VPN أو الوصول عن بعد",
           "lab_hardware": "العتاد (لوحة المفاتيح، العارض...)", "online_platform": "المنصة الإلكترونية"},
}
FALLBACK = {
    "en": "🤔 <b>Sorry, I didn't understand.</b><br>I can help with Wi-Fi, passwords, email, printers, software and more. Can you describe your IT problem in another way?",
    "fr": "🤔 <b>Désolé, je n'ai pas compris.</b><br>Je peux aider pour le Wi-Fi, les mots de passe, les e-mails, les imprimantes, les logiciels... Pouvez-vous décrire votre problème autrement ?",
    "ar": "🤔 <b>عذرا، لم أفهم.</b><br>يمكنني المساعدة في الواي فاي وكلمات المرور والبريد والطابعات والبرامج وغيرها. هل يمكنك وصف مشكلتك بطريقة أخرى؟",
}
ASK = {
    "en": "🤔 <b>I want to be sure I help you with the right problem.</b><br>Is it about <b>{a}</b> or <b>{b}</b>?",
    "fr": "🤔 <b>Je veux être sûr de bien vous aider.</b><br>Est-ce à propos de <b>{a}</b> ou de <b>{b}</b> ?",
    "ar": "🤔 <b>أريد التأكد من أنني أساعدك في المشكلة الصحيحة.</b><br>هل الأمر يتعلق بـ <b>{a}</b> أم بـ <b>{b}</b>؟",
}

# --- Find the intent of a message ---
def classify(message):
    lang = detect_language(message)
    message_vector = vectorizer.transform([message])
    similarities = cosine_similarity(message_vector, question_vectors)[0]

    best_per_intent = {}
    for i, score in enumerate(similarities):
        name = intent_names[i]
        if score > best_per_intent.get(name, (-1, 0))[0]:
            best_per_intent[name] = (score, i)
    ranked = sorted(best_per_intent.items(), key=lambda x: -x[1][0])
    (top, (score1, index1)), (second, (score2, _)) = ranked[0], ranked[1]

    if score1 < THRESHOLD:
        return {"kind": "fallback", "lang": lang}
    if top in LABELS["en"] and second in LABELS["en"] and score2 >= score1 - 0.03:
        return {"kind": "ask", "lang": lang, "a": top, "b": second}
    return {"kind": "answer", "lang": lang, "intent": top, "index": index1}

# --- The function the server calls ---
def get_answer(message):
    result = classify(message)
    lang = result["lang"]
    if result["kind"] == "fallback":
        return FALLBACK[lang]
    if result["kind"] == "ask":
        return ASK[lang].format(a=LABELS[lang][result["a"]], b=LABELS[lang][result["b"]])
    replies = answers[result["index"]]
    choices = replies[lang] or replies["en"]        # no translation yet -> answer in English
    return random.choice(choices)
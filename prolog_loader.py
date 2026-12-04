"""
prolog_loader.py
----------------
Reads our Prolog knowledge base (intents_it_support.pl) and gives the data
to chatbot.py as a normal Python dictionary.

No extra library is needed (no SWI-Prolog, no pyswip): our .pl file only
contains simple one-line facts, so a few regular expressions are enough.

The file has 3 kinds of facts we care about:
    intent(wifi).
    example(wifi, "wifi not working").
    response(wifi, en, "Turn Wi-Fi off and on...").
(context(...) facts are only informative, the bot does not use them.)
"""
import json
import re

# One pattern per kind of fact.
# ((?:[^"\\]|\\.)*) means: any characters, where \" (escaped quote) is allowed.
RE_INTENT   = re.compile(r'^intent\(\s*(\w+)\s*\)\.$')
RE_EXAMPLE  = re.compile(r'^example\(\s*(\w+)\s*,\s*"((?:[^"\\]|\\.)*)"\s*\)\.$')
RE_RESPONSE = re.compile(r'^response\(\s*(\w+)\s*,\s*(\w+)\s*,\s*"((?:[^"\\]|\\.)*)"\s*\)\.$')


def unescape(text):
    """Turn Prolog escapes into real characters: \\" becomes " and so on."""
    return json.loads('"' + text + '"')


def load_intents(path):
    """
    Returns a dictionary like this (same order as in the .pl file):
        {
          "wifi": {"text": ["wifi not working", ...],
                   "en": [...], "fr": [...], "ar": [...]},
          ...
        }
    """
    intents = {}

    with open(path, encoding="utf-8") as file:      # UTF-8 for Arabic and accents
        for line in file:
            line = line.strip()

            # Skip empty lines and comments (lines starting with %)
            if not line or line.startswith("%"):
                continue

            # intent(Name).  -> create an empty entry for this intent
            match = RE_INTENT.match(line)
            if match:
                intents[match.group(1)] = {"text": [], "en": [], "fr": [], "ar": []}
                continue

            # example(Name, "text").  -> add one example question
            match = RE_EXAMPLE.match(line)
            if match:
                intents[match.group(1)]["text"].append(unescape(match.group(2)))
                continue

            # response(Name, Lang, "text").  -> add one answer in that language
            match = RE_RESPONSE.match(line)
            if match:
                name, lang, text = match.groups()
                intents[name][lang].append(unescape(text))

    return intents

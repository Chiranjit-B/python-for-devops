import wikipedia

wikipedia.set_user_agent(
    "python-for-devops/1.0 (https://github.com/Chiranjit-B/python-for-devops)"
)

def wiki(name="War Goddess", length=1):
    """This is a wikipedia fetcher"""

    my_wiki = wikipedia.summary(name, length)
    return my_wiki

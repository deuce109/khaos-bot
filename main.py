import os
import discord
import bot.client
import bot.discovery as discovery
import logging

FORMAT = '%(asctime)s : %(levelname)s : %(message)s'

logging.basicConfig(format=FORMAT)

def get_secret():
    secret = ""
    try:
        with open("/run/secrets/KHAOS_BOT_TOKEN") as secret_reader:
            secret = secret_reader.read().replace('\n', '')
    except Exception as e:
        logging.warning(f"Could not read secret from file: {e}")


    return secret if secret else os.getenv('KHAOS_BOT_TOKEN', "")

discovery.load_plugins()

intents = discord.Intents.default()
intents.message_content = True
secret = get_secret()

print("Secret read from file \"%s\"" % secret)


client = bot.client.MyClient(intents=intents, secret=get_secret())
client.start_bot()
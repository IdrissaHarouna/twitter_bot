require "dotenv"
require "twitter"
Dotenv.load

# Création du client Twitter
client = Twitter::REST::Client.new do |config|
  config.consumer_key        = ENV["TWITTER_CONSUMER_KEY"]
  config.consumer_secret     = ENV["TWITTER_CONSUMER_SECRET"]
  config.access_token        = ENV["TWITTER_ACCESS_TOKEN"]
  config.access_token_secret = ENV["TWITTER_ACCESS_SECRET"]
end

# Vérification de la connexion
begin
  me = client.verify_credentials
  puts "✅ Connecté en tant que #{me.screen_name}"
rescue Twitter::Error::Unauthorized
  puts "❌ Erreur : Clés invalides ou plan API non autorisé."
  exit
end

# --- Fonction tweet test (sécurisé) ---
def tweet_test(client)
  message = "Bonjour Twitter! Ceci est un test depuis mon bot. #hello_world"
  begin
    client.update(message)
    puts "✅ Tweet test envoyé : #{message}"
  rescue Twitter::Error => e
    puts "❌ Erreur lors du tweet : #{e.message}"
  end
end

# Appel de la fonction test
tweet_test(client)

# --- Si tout est ok, tu peux ensuite appeler ton bot ---
# require_relative "lib/twitter_bot"
# bot = TwitterBot.new
# journalists = ["@jcunniet", "@Aziliz31", "@ssoumier", "@marionsouzeau", "@gaellombart"]
# bot.say_hello(journalists)
# bot.like_hello
# bot.follow_hello
# bot.live_like_and_follow  # optionnel

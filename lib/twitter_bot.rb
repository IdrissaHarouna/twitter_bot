require "twitter"
require "dotenv"

Dotenv.load

class TwitterBot
  def initialize
    @client = Twitter::REST::Client.new do |config|
      config.consumer_key        = ENV["TWITTER_CONSUMER_KEY"]
      config.consumer_secret     = ENV["TWITTER_CONSUMER_SECRET"]
      config.access_token        = ENV["TWITTER_ACCESS_TOKEN"]
      config.access_token_secret = ENV["TWITTER_ACCESS_SECRET"]
    end
  end

  def say_hello(handles)
    handles.sample(5).each do |handle|
      message = "Bonjour #{handle} 👋 Merci pour vos articles, vous êtes géniaux ! #hello_world @TS_4Afreeka"
      @client.update(message)
      puts "✅ Tweet envoyé à #{handle}"
      sleep(10) # évite le ban
    end
  end

  def like_hello
    tweets = @client.search("#hello_world", result_type: "recent").take(25)
    tweets.each do |tweet|
      @client.favorite(tweet)
      puts "❤️ Like sur #{tweet.user.screen_name}"
    end
  end

  def follow_hello
    users = @client.search("#hello_world", result_type: "recent").take(20).map(&:user)
    users.each do |user|
      @client.follow(user)
      puts "👥 Follow de #{user.screen_name}"
    end
  end

  def live_like_and_follow
    streaming = Twitter::Streaming::Client.new do |config|
      config.consumer_key        = ENV["XWagYHwnfrKttSGNrCgJ4BpVA"]
      config.consumer_secret     = ENV["jqAzIDAdUT6XpWdVV18hhbQk4ItUjTwtf6JmVzcLkSssg8BQYX"]
      config.access_token        = ENV["1850183652535099392-1H64ED92yOxoZQuoAyiJBWJ2YXhPMC"]
      config.access_token_secret = ENV["qbQoFd3uNxZYNbMG00op11OSRQBfgpKlwYdx28hIsTUH3"]
    end

    streaming.filter(track: "#hello_world") do |object|
      if object.is_a?(Twitter::Tweet)
        @client.favorite(object) rescue nil
        @client.follow(object.user) rescue nil
        puts "🔥 Nouveau tweet détecté : #{object.text}"
      end
    end
  end
end

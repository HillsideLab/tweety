module TweetsHelper
    # Builds the inline style for a post. The URL is quoted so that it cannot
    # end the CSS string and add rules of its own.
    def tweet_background_style(url)
        return unless Tweet.web_url?(url)
        escaped = url.gsub(/["\\\r\n\f]/) { |c| format('%%%02X', c.ord) }
        %(background-image: url("#{escaped}");)
    end
end

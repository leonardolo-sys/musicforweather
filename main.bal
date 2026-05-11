import ballerina/http;

listener http:Listener httpDefaultListener = http:getDefaultListener();

service /MusicMood on httpDefaultListener {
    resource function get playlist(@http:Query string location) returns json|record {|
        *http:InternalServerError;
        record {|
            (string|int|boolean|string[]|int[]|boolean[])...;
        |} headers?;
    |}|error {
        do {
            WeatherData weatherResponse = check WeatherAPIClient->get(string `/current.json?q=${location}&key=${WEATHER_API_KEY}`);
            string mood = getMusicMood(weatherResponse.current.condition.code);
            SpotifyPlaylist spotifyResponse = check SpotifyClient->get(string `/search?q=${mood}&type=playlist`);
            return transform(weatherResponse, spotifyResponse);
        } on fail error err {
            return error("unhandled error", err);
        }
    }

}

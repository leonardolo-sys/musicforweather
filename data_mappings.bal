function transform(WeatherData weatherData, SpotifyPlaylist spotifyData) returns MusicSuggestion => {
    musicMood: getMusicMood(weatherData.current.condition.code),
    playlist: from var item in spotifyData.playlists.items
        select {name: item is () ? "" : item.name, url: item is () ? "" : item.external_urls.spotify, artist: item is () ? "" : item.owner.display_name},
    weather: weatherData.current.condition.text,
    location: weatherData.location.name
};

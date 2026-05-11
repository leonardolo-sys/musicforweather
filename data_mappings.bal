function transform(WeatherData weatherData, SpotifyPlaylist spotifyData) returns MusicSuggestion => {
    musicMood: getMusicMood(weatherData.current.condition.code),
    playlist: from var item in spotifyData.playlists.items
        where item is ItemsItem && item.name != "" && item.external_urls.spotify != "" && item.owner.display_name != ""
        select {name: item.name, url: item.external_urls.spotify, artist: item.owner.display_name},
    weather: weatherData.current.condition.text,
    location: weatherData.location.name
};

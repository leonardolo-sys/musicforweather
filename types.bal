
type Location record {|
    string name;
    string region;
    string country;
    decimal lat;
    decimal lon;
    string tz_id;
    int localtime_epoch;
    string localtime;
|};

type Condition record {|
    string text;
    string icon;
    int code;
|};

type Current record {|
    int last_updated_epoch;
    string last_updated;
    decimal temp_c;
    decimal temp_f;
    int is_day;
    Condition condition;
    decimal wind_mph;
    decimal wind_kph;
    int wind_degree;
    string wind_dir;
    int pressure_mb;
    int pressure_in;
    int precip_mm;
    int precip_in;
    int humidity;
    int cloud;
    decimal feelslike_c;
    decimal feelslike_f;
    int windchill_c;
    decimal windchill_f;
    decimal heatindex_c;
    decimal heatindex_f;
    decimal dewpoint_c;
    decimal dewpoint_f;
    int vis_km;
    int vis_miles;
    decimal uv;
    decimal gust_mph;
    decimal gust_kph;
    int will_it_rain;
    int chance_of_rain;
    int will_it_snow;
    int chance_of_snow;
    decimal short_rad;
    decimal diff_rad;
    int dni;
    decimal gti;
|};

type WeatherData record {|
    Location location;
    Current current;
|};

type External_urls record {|
    string spotify;
|};

type ImagesItem record {|
    int? height;
    string url;
    int? width;
|};

type Images ImagesItem[];

type Owner record {|
    string display_name;
    External_urls external_urls;
    string href;
    string id;
    string 'type;
    string uri;
|};

type Tracks record {|
    string href;
    int total;
|};

type Items ItemsItem?[];

type ItemsItem record {|
    boolean collaborative;
    string description;
    External_urls external_urls;
    string href;
    string id;
    Images images;
    string name;
    Owner owner;
    () primary_color;
    boolean 'public;
    string snapshot_id;
    Tracks items;
    string 'type;
    string uri;
|};

type Playlists record {|
    string href;
    int 'limit;
    string next;
    int offset;
    ()? previous;
    int total;
    Items items;
|};

type SpotifyPlaylist record {|
    Playlists playlists;
|};

type PlayListInfoType record {|
    string name;
    string url;
    string artist;
|};

type MusicSuggestion record {|
    string location;
    string weather;
    string musicMood;
    PlayListInfoType[] playlist;
|};

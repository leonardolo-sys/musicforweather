function getMusicMood(int weatherCode) returns string {
    match weatherCode {
        1000 => {
            return "Upbeat & Energetic";
        }
        1003|1006|1009 => {
            return "Mellow & Chill";
        }
        1030|1135|1147 => {
            return "Ambient & Dreamy";
        }
        1063|1150|1153|1180|1183|1240 => {
            return "Lo-Fi & Cozy";
        }
        1186|1189|1192|1195|1243|1246 => {
            return "Moody Jazz & Blues";
        }
        1087|1273|1276 => {
            return "Epic & Cinematic";
        }
        1066|1114|1210|1213|1216|1219|1222|1225|1255|1258|1279|1282 => {
            return "Acoustic & Folk";
        }
        1117 => {
            return "Dark Ambient";
        }
        1069|1072|1168|1171|1198|1201|1204|1207|1249|1252 => {
            return "Indie & Melancholic";
        }
        1237|1261|1264 => {
            return "Synthwave & Cold";
        }
    }
    return "Eclectic Mix";
}


function determineMusicMood(string weatherCondition, decimal temperature) returns string {
    string lowerCondition = weatherCondition.toLowerAscii();
    if lowerCondition.includes("sunny") || lowerCondition.includes("clear") {
        return "Upbeat";
    } else if lowerCondition.includes("rain") || lowerCondition.includes("drizzle") {
        return "Mellow";
    } else if lowerCondition.includes("cloud") || lowerCondition.includes("overcast") {
        return "Calm";
    } else if lowerCondition.includes("snow") || lowerCondition.includes("blizzard") {
        return "Cozy";
    } else if lowerCondition.includes("storm") || lowerCondition.includes("thunder") {
        return "Intense";
    } else if temperature > 30.0d {
        return "Energetic";
    } else if temperature < 10.0d {
        return "Relaxing";
    } else {
        return "Balanced";
    }
}
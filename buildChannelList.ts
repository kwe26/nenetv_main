export async function channels() {
    function channelKey(name: string, image: string, streamString: string){
        return {
            name,
            image,
            streamString
        }
    }

    function countryKey(name: string, code: string, channels: any[]){
        return {
            name,
            code,
            channels
        }
    }

    return [
        countryKey("India", "IN", [
            channelKey("DD News", "https://ddnews.gov.in/wp-content/uploads/2024/11/DDNews.jpg", "ddnews")
        ]),
        countryKey("Russia", "RU", [
            channelKey("RT TV", "https://thumb.wikimedia.org/wikipedia/commons/thumb/a/a0/Russia-today-logo.svg/1280px-Russia-today-logo.svg.png", "rttv")
        ]),
        countryKey("United Kingdom", "UK", [
            channelKey("BBC News", "https://thumb.wikimedia.org/wikipedia/commons/thumb/6/62/BBC_News_2019.svg/250px-BBC_News_2019.svg.png", "bbcnews")
        ]),
        countryKey("North Korea", "KP", [
            channelKey("Korean Central Television", "https://upload.wikimedia.org/wikipedia/commons/a/a9/KCTV_logo_2012_now.png", "kcntv")
        ])
    ];
}

export async function channelInfo(name: string) {
    if(name == "ddnews") {
        return {
            name: "Doordarshan News",
            always: true,
            country: "REP. OF INDIA"
        }
    }

    if(name == "rttv") {
        return {
            name: "RT TV",
            always: true,
            country: "RUSSIAN FED."
        }
    }

    if(name == "bbcnews") {
        return {
            name: "BBC",
            always: true,
            country: "United Kingdom"
        }
    }

    if(name == "kcntv") {
        return {
            name: "Korean Central Television",
            always: false,
            country: "DPR Korea"
        }
    }
}
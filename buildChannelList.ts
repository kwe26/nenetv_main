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
            channelKey("DD News", "", "ddnews")
        ]),
        countryKey("Russia", "RU", [
            channelKey("RT TV", "", "rttv")
        ]),
        countryKey("United Kingdom", "UK", [
            channelKey("BBC News", "", "bbcnews")
        ]),
        countryKey("North Korea", "KP", [
            channelKey("Korean Central Television", "", "kctv")
        ])
    ];
}
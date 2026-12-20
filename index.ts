
import express from "express";
import { Readable } from "node:stream";
import { channelInfo, channels } from "./buildChannelList";

const app = express();

app.use(express.static("web"));

app.get("/index", (req, res) => {
    res.json({
        status: true,
        message: "all ok!"
    });
});

app.get("/", (req, res) => {
    res.sendFile("web/index.html")
})

app.get("/list/channels", async (req, res) => {
    res.json(await channels());
})

app.get("/channelinfo/:channel", async (req,res) => {
    res.json(await channelInfo(req.params.channel));
});

app.get("/proxy/channel/:channel", async (req, res) => {
    const channels: any = await import("./streams.json");

    const channel: string = req.params.channel!;

    if (!Object.hasOwn(channels, channel)) {
        return res.status(404).send("Channel not found");
    }

    try {
        const source = new URL(channels[channel]);
        const uri = new URL(req.query.url || source.href);

        // Prevent misuse as an open proxy
        if (uri.origin !== source.origin) {
            return res.status(403).send("Forbidden origin");
        }

        const response: any = await fetch(uri, {
            redirect: "error",
            headers: {
                ...(req.headers.range
                    ? { Range: req.headers.range }
                    : {})
            }
        });

        if (!response.ok) {
            return res.sendStatus(response.status);
        }

        const contentType =
            response.headers.get("content-type") || "";

        res.setHeader("Access-Control-Allow-Origin", "*");

        const proxyUrl = (path: string) => {
            const absolute = new URL(path, uri).href;

            return `/proxy/channel/${channel}?url=${encodeURIComponent(absolute)}`;
        };

        // Handle M3U8 playlists
        if (
            uri.pathname.endsWith(".m3u8") ||
            contentType.toLowerCase().includes("mpegurl")
        ) {
            const playlist = await response.text();

            const modified = playlist
                .split(/\r?\n/)
                .map((line: string) => {
                    if (!line.trim()) return line;

                    if (line.startsWith("#")) {
                        return line.replace(
                            /URI="([^"]+)"/g,
                            (_, path) => `URI="${proxyUrl(path)}"`
                        );
                    }

                    return proxyUrl(line.trim());
                })
                .join("\n");

            res.setHeader(
                "Content-Type",
                "application/vnd.apple.mpegurl"
            );

            res.setHeader("Cache-Control", "no-cache");

            return res.send(modified);
        }

        // Handle TS, M4S and other HLS resources
        res.status(response.status);

        for (const header of [
            "content-type",
            "content-length",
            "content-range",
            "accept-ranges",
            "cache-control"
        ]) {
            const value = response.headers.get(header);

            if (value) res.setHeader(header, value);
        }

        const stream = Readable.fromWeb(response.body);

        stream.on("error", () => res.destroy());
        res.on("close", () => stream.destroy());

        stream.pipe(res);

    } catch (error) {
        console.error("[HLS Proxy]", error);

        if (!res.headersSent) {
            res.status(502).send("Unable to fetch stream");
        } else {
            res.destroy();
        }
    }
});

app.listen(3913, () => {
    console.log("NeneTV Listening at :3913");
});
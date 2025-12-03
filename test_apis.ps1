$urls = @(
    "https://www.pangujiexi.com/pangu/?url=",
    "https://jx.xmflv.com/?url=",
    "https://jx.jsonplayer.com/player/?=&url=",
    "https://jx.777jiexi.com/player/?url=",
    "https://vip.lianfaka.com/vip/?url=",
    "https://www.8090g.cn/jiexi/?url=",
    "https://jx.m3u8.tv/jiexi/?url=",
    "https://www.yemu.xyz/?url=",
    "https://jx.aiduang.com/?url=",
    "https://www.ckplayer.vip/jiexi/?url=",
    "https://jx.playerjy.com/?url=",
    "https://jx.yparse.com/index.php?url=",
    "https://z1.m1907.cn/?jx=",
    "https://jx.blbo.cc:4433/?url=",
    "https://im1907.top/?jx=",
    "https://www.nxflv.com/?url=",
    "https://jx.bozrc.com:4433/player/?url=",
    "https://api.jiexi.la/?url=",
    "https://www.playm3u8.cn/jiexi.php?url=",
    "https://www.administratorw.com/video.php?url=",
    "https://jx.618g.com/?url=",
    "https://jx.598110.com/?url="
)

foreach ($url in $urls) {
    try {
        $base = $url.Split("?")[0]
        $response = Invoke-WebRequest -Uri $base -TimeoutSec 5 -ErrorAction Stop
        if ($response.StatusCode -eq 200) {
            Write-Host "OK: $url"
        } else {
            Write-Host "FAIL: $url (Status: $($response.StatusCode))"
        }
    } catch {
        Write-Host "FAIL: $url (Error: $($_.Exception.Message))"
    }
}

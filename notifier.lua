-- notifier.lua
-- Roblox Lua Exploit Script for Delta
-- Sends $/s info, players, and jobID to external server

local HttpService = game:GetService("HttpService")

-- ====== 設定 ======
local ENDPOINT = "https://your-colab-or-railway-app.com/notify" -- PythonサーバーURL
local PLAYER = game.Players.LocalPlayer

-- ====== 数値取得サンプル ($/s の UI Label から読む想定) ======
-- TODO: 実際のUIオブジェクトに合わせて書き換える
local function getEarningsPerSec()
    -- 例: "1.5M/s" のような文字列を返す想定
    local label = game.Players.LocalPlayer.PlayerGui.StatsFrame["$/s"]
    if label and label.Text then
        return label.Text
    else
        return "0/s"
    end
end

-- ====== データ送信 ======
local function sendData()
    local payload = {
        value = getEarningsPerSec(),
        jobId = game.JobId,
        players = string.format("%d/%d", #game.Players:GetPlayers(), game.Players.MaxPlayers),
        timestamp = os.date("!%Y-%m-%d %H:%M:%S") -- UTC時刻
    }

    local json = HttpService:JSONEncode(payload)

    syn.request({
        Url = ENDPOINT,
        Method = "POST",
        Headers = {
            ["Content-Type"] = "application/json"
        },
        Body = json
    })
end

-- ====== ループ送信（10秒ごと） ======
while task.wait(10) do
    pcall(sendData)
end

-- =================================================================
-- 🏢 1. 土台（ハブのメニュー画面を表示する設定）
-- =================================================================
local OrionLib = loadstring(game:HttpGet(('https://githubusercontent.com')))()
local Window = OrionLib:MakeWindow({
    Name = "最強カスタムチートハブ", -- ハブのタイトル
    HidePremium = false, SaveConfig = true, ConfigFolder = "MyPremiumHub"
})

-- =================================================================
-- 📑 2. タブ（メニューのページ分け）
-- =================================================================
local CheatTab = Window:MakeTab({ Name = "無敵・特殊機能", Icon = "rbxassetid://4483345998" })

-- =================================================================
-- 🔘 3. あなたのリクエスト機能を追加！
-- =================================================================

-- 【機能1：体力を2億＆無敵バリアボタン】
CheatTab:AddButton({
    Name = "体力を2億にして無敵バリアを張る",
    Callback = function()
        -- 🌟 最大体力と体力を200,000,000にする
        local char = game.Players.LocalPlayer.Character
        if char and char:FindFirstChild("Humanoid") then
            char.Humanoid.MaxHealth = 200000000
            char.Humanoid.Health = 200000000
            
            -- 🌟 物理攻撃をすべて無効化する公式バリアを体に付与する
            local ff = Instance.new("ForceField")
            ff.Parent = char
        end
    end    
})

-- 【機能2：当たり判定をON/OFFできるスイッチ】
local NoclipConnection -- スイッチの状態を保存する変数
CheatTab:AddToggle({
    Name = "壁すり抜け (当たり判定OFF)",
    Default = false,
    Callback = function(Value)
        -- Valueの中には、スイッチがONなら「true」、OFFなら「false」が入る
        if Value then
            -- 🌟 スイッチがONのとき：常に体全体のパーツの当たり判定（CanCollide）を消し続ける
            NoclipConnection = game:GetService("RunService").Stepped:Connect(function()
                local char = game.Players.LocalPlayer.Character
                if char then
                    for _, part in pairs(char:GetDescendants()) do
                        if part:IsA("BasePart") then
                            part.CanCollide = false
                        end
                    end
                end
            end)
        else
            -- 🌟 スイッチがOFFのとき：すり抜け機能をストップする
            if NoclipConnection then
                NoclipConnection:Disconnect()
            end
        end
    end
})

-- =================================================================
-- 🚪 4. ハブを開くためのおまじない
-- =================================================================
OrionLib:Init()

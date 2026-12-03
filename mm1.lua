-- buy.lua
-- Обычный LocalScript для StarterPlayer > StarterPlayerScripts.
-- 8 — настройки, 9 — окно демо-покупки.
-- Картинки берутся из папки workspace инжектора (Xeno / Arceus X и т.д.) через getcustomasset.
-- Просто закинь .jpg / .jpeg / .png в папку workspace и нажми "Обновить список".
local externalLinks = {
    -- ["https://raw.githubusercontent.com/username/repo/main/icon.png"] = "1234567890",
}

local Players = game:GetService("Players")
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
if playerGui:FindFirstChild("PurchaseDemo") then
    warn("PurchaseDemo уже установлен. Используй одну версию интерфейса.")
    return
end

local function createGui()
    local layout = {
        [1] = {0, "ScreenGui", "PurchaseDemo", {DisplayOrder = 25, Enabled = true, ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true, ClipToDeviceSafeArea = false, SafeAreaCompatibility = Enum.SafeAreaCompatibility.None, ScreenInsets = Enum.ScreenInsets.None}, {}},
        [2] = {1, "CanvasGroup", "ModalCanvas", {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}, {}},
        [3] = {2, "TextButton", "Backdrop", {BackgroundColor3 = Color3.new(0.019607844, 0.019607844, 0.050980393), BackgroundTransparency = 0.2199999988079071, BorderSizePixel = 0, Selectable = false, Size = UDim2.new(1, 0, 1, 0), Text = "", AutoButtonColor = false, Modal = true}, {}},
        [4] = {2, "CanvasGroup", "Modal", {AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(1, 0, 1, 0), ZIndex = 2}, {}},
        [5] = {4, "Frame", "Settings", {AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.new(0.090196081, 0.090196081, 0.16470589), BorderSizePixel = 0, Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 410, 0, 560), Visible = false}, {}},
        [6] = {5, "UICorner", "UICorner", {CornerRadius = UDim.new(0, 15)}, {}},
        [7] = {5, "UIStroke", "UIStroke", {Color = Color3.new(0.29411766, 0.27450982, 0.44313726), Transparency = 0.2199999988079071}, {}},
        [8] = {5, "UIScale", "PanelScale", {}, {}},
        [9] = {5, "Frame", "SettingsAccent", {BackgroundColor3 = Color3.new(0.74509805, 0.67843139, 1), BorderSizePixel = 0, Position = UDim2.new(0, 22, 0, 0), Size = UDim2.new(0, 44, 0, 3)}, {}},
        [10] = {9, "UICorner", "UICorner", {CornerRadius = UDim.new(0, 2)}, {}},
        [11] = {5, "TextLabel", "DemoLabel", {BackgroundTransparency = 1, Position = UDim2.new(0, 22, 0, 14), Size = UDim2.new(0, 335, 0, 18), Text = "", Visible = false, TextColor3 = Color3.new(0.74509805, 0.67843139, 1), TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)}, {}},
        [12] = {5, "TextLabel", "Title", {BackgroundTransparency = 1, Position = UDim2.new(0, 22, 0, 37), Size = UDim2.new(0, 335, 0, 32), Text = "Настройки покупки", TextColor3 = Color3.new(0.96862745, 0.96078432, 1), TextSize = 25, TextXAlignment = Enum.TextXAlignment.Left, FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)}, {}},
        [13] = {5, "TextButton", "Close", {BackgroundColor3 = Color3.new(0.12941177, 0.13333334, 0.22352941), Position = UDim2.new(0, 358, 0, 16), Size = UDim2.new(0, 32, 0, 32), Text = "×", TextColor3 = Color3.new(0.96862745, 0.96078432, 1), TextSize = 15, FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)}, {}},
        [14] = {13, "UICorner", "UICorner", {CornerRadius = UDim.new(0, 9)}, {}},
        [15] = {5, "TextLabel", "ItemNameLabel", {BackgroundTransparency = 1, Position = UDim2.new(0, 22, 0, 83), Size = UDim2.new(0, 366, 0, 17), Text = "Название", TextColor3 = Color3.new(0.73333335, 0.72549021, 0.82745099), TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)}, {}},
        [16] = {5, "TextBox", "ItemName", {BackgroundColor3 = Color3.new(0.12941177, 0.13333334, 0.22352941), Position = UDim2.new(0, 22, 0, 103), Size = UDim2.new(0, 366, 0, 35), Text = "Rocket", PlaceholderColor3 = Color3.new(0.73333335, 0.72549021, 0.82745099), TextColor3 = Color3.new(0.96862745, 0.96078432, 1), TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal), ClearTextOnFocus = false}, {}},
        [17] = {16, "UICorner", "UICorner", {}, {}},
        [18] = {16, "UIPadding", "UIPadding", {PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 11)}, {}},
        [19] = {5, "TextLabel", "PriceLabel", {BackgroundTransparency = 1, Position = UDim2.new(0, 22, 0, 145), Size = UDim2.new(0, 366, 0, 17), Text = "Цена в Robux", TextColor3 = Color3.new(0.73333335, 0.72549021, 0.82745099), TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)}, {}},
        [20] = {5, "TextBox", "Price", {BackgroundColor3 = Color3.new(0.12941177, 0.13333334, 0.22352941), Position = UDim2.new(0, 22, 0, 165), Size = UDim2.new(0, 366, 0, 35), Text = "50", PlaceholderColor3 = Color3.new(0.73333335, 0.72549021, 0.82745099), TextColor3 = Color3.new(0.96862745, 0.96078432, 1), TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal), ClearTextOnFocus = false}, {}},
        [21] = {20, "UICorner", "UICorner", {}, {}},
        [22] = {20, "UIPadding", "UIPadding", {PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 11)}, {}},
        [23] = {5, "TextLabel", "IconIdLabel", {BackgroundTransparency = 1, Position = UDim2.new(0, 22, 0, 207), Size = UDim2.new(0, 366, 0, 17), Text = "Иконка  ·  ID Roblox или ссылка", TextColor3 = Color3.new(0.73333335, 0.72549021, 0.82745099), TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)}, {}},
        [24] = {5, "TextBox", "IconId", {BackgroundColor3 = Color3.new(0.12941177, 0.13333334, 0.22352941), Position = UDim2.new(0, 22, 0, 227), Size = UDim2.new(0, 366, 0, 35), Text = "", PlaceholderText = "ID, ссылка Roblox или ссылка из ImageLinks", PlaceholderColor3 = Color3.new(0.73333335, 0.72549021, 0.82745099), TextColor3 = Color3.new(0.96862745, 0.96078432, 1), TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal), ClearTextOnFocus = false}, {}},
        [25] = {24, "UICorner", "UICorner", {}, {}},
        [26] = {24, "UIPadding", "UIPadding", {PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 11)}, {}},
        [27] = {5, "TextLabel", "StartingBalanceLabel", {BackgroundTransparency = 1, Position = UDim2.new(0, 22, 0, 269), Size = UDim2.new(0, 366, 0, 17), Text = "Баланс до покупки", TextColor3 = Color3.new(0.73333335, 0.72549021, 0.82745099), TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)}, {}},
        [28] = {5, "TextBox", "StartingBalance", {BackgroundColor3 = Color3.new(0.12941177, 0.13333334, 0.22352941), Position = UDim2.new(0, 22, 0, 289), Size = UDim2.new(0, 366, 0, 35), Text = "7451", PlaceholderColor3 = Color3.new(0.73333335, 0.72549021, 0.82745099), TextColor3 = Color3.new(0.96862745, 0.96078432, 1), TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal), ClearTextOnFocus = false}, {}},
        [29] = {28, "UICorner", "UICorner", {}, {}},
        [30] = {28, "UIPadding", "UIPadding", {PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 11)}, {}},
        [31] = {5, "TextLabel", "Validation", {BackgroundTransparency = 1, Position = UDim2.new(0, 22, 0, 329), Size = UDim2.new(0, 366, 0, 19), Text = "", TextColor3 = Color3.new(1, 0.65098041, 0.71372551), TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)}, {["UnregisteredImageLink"] = "Добавьте ссылку с фотохостинга в ImageLinks.", ["InvalidName"] = "Введите название длиной от 1 до 48 символов.", ["InvalidIcon"] = "Укажите ID изображения или ссылку Roblox.", ["InvalidAmounts"] = "Цена и баланс — целые числа от 0 до 999 999 999."}},
        [32] = {5, "TextButton", "Save", {BackgroundColor3 = Color3.new(0.74509805, 0.67843139, 1), Position = UDim2.new(0, 22, 0, 351), Size = UDim2.new(0, 366, 0, 40), Text = "Сохранить", TextColor3 = Color3.new(0.094117649, 0.06666667, 0.18431373), TextSize = 15, FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)}, {}},
        [33] = {32, "UICorner", "UICorner", {CornerRadius = UDim.new(0, 9)}, {}},
        [34] = {4, "Frame", "Success", {AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.new(0.098039217, 0.10196079, 0.12156863), BorderSizePixel = 0, Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 458, 0, 237), Visible = false}, {}},
        [35] = {34, "UICorner", "UICorner", {CornerRadius = UDim.new(0, 17)}, {}},
        [36] = {34, "UIStroke", "UIStroke", {Color = Color3.new(0.15294118, 0.15686275, 0.17254902)}, {}},
        [37] = {34, "UIScale", "PanelScale", {}, {}},
        [38] = {34, "TextLabel", "Title", {BackgroundTransparency = 1, Position = UDim2.new(0, 21, 0, 12), Size = UDim2.new(0, 305, 0, 35), Text = "Purchase completed", TextColor3 = Color3.new(0.83529413, 0.84313726, 0.86666667), TextSize = 24, TextXAlignment = Enum.TextXAlignment.Left, FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)}, {}},
        [39] = {34, "TextButton", "Close", {BackgroundTransparency = 1, Position = UDim2.new(0, 409, 0, 12), Size = UDim2.new(0, 32, 0, 32), Text = "", AutoButtonColor = false}, {}},
        [40] = {39, "Frame", "Frame", {AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.new(0.97254902, 0.97647059, 0.98431373), BorderSizePixel = 0, Position = UDim2.new(0, 16, 0, 16), Rotation = 45, Size = UDim2.new(0, 18, 0, 1)}, {}},
        [41] = {40, "UICorner", "UICorner", {CornerRadius = UDim.new(0, 2)}, {}},
        [42] = {39, "Frame", "Frame", {AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.new(0.97254902, 0.97647059, 0.98431373), BorderSizePixel = 0, Position = UDim2.new(0, 16, 0, 16), Rotation = 135, Size = UDim2.new(0, 18, 0, 1)}, {}},
        [43] = {42, "UICorner", "UICorner", {CornerRadius = UDim.new(0, 2)}, {}},
        [44] = {34, "TextLabel", "DemoNotice", {AnchorPoint = Vector2.new(0.5, 0), BackgroundColor3 = Color3.new(0.11372549, 0.1254902, 0.17254902), BackgroundTransparency = 0.10000000149011612, Position = UDim2.new(0.5, 0, 1, 7), Size = UDim2.new(0, 244, 0, 22), ZIndex = 2, Text = "", Visible = false, TextColor3 = Color3.new(0.96862745, 0.96078432, 1), TextSize = 11, FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)}, {}},
        [45] = {44, "UICorner", "UICorner", {CornerRadius = UDim.new(0, 11)}, {}},
        [46] = {34, "Frame", "Check", {BackgroundTransparency = 1, Position = UDim2.new(0, 210, 0, 71), Size = UDim2.new(0, 38, 0, 38)}, {}},
        [47] = {46, "UICorner", "UICorner", {CornerRadius = UDim.new(0, 20)}, {}},
        [48] = {46, "UIStroke", "UIStroke", {Color = Color3.new(0.83529413, 0.84313726, 0.86666667), Thickness = 3}, {}},
        [49] = {46, "Frame", "Frame", {AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.new(0.83529413, 0.84313726, 0.86666667), BorderSizePixel = 0, Position = UDim2.new(0, 13, 0, 22), Rotation = 45, Size = UDim2.new(0, 10, 0, 3)}, {}},
        [50] = {49, "UICorner", "UICorner", {CornerRadius = UDim.new(0, 2)}, {}},
        [51] = {46, "Frame", "Frame", {AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.new(0.83529413, 0.84313726, 0.86666667), BorderSizePixel = 0, Position = UDim2.new(0, 21, 0, 19), Rotation = -45, Size = UDim2.new(0, 18, 0, 3)}, {}},
        [52] = {51, "UICorner", "UICorner", {CornerRadius = UDim.new(0, 2)}, {}},
        [53] = {34, "TextLabel", "Confirmation", {BackgroundTransparency = 1, Position = UDim2.new(0, 21, 0, 120), Size = UDim2.new(0, 416, 0, 39), Text = "You have successfully bought {item}.", TextColor3 = Color3.new(0.83529413, 0.84313726, 0.86666667), TextSize = 18, TextWrapped = true, FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)}, {}},
        [54] = {34, "TextButton", "Done", {BackgroundColor3 = Color3.new(0.2, 0.37254903, 1), Position = UDim2.new(0, 21, 0, 176), Size = UDim2.new(0, 416, 0, 40), Text = "OK", TextColor3 = Color3.new(0.97254902, 0.97647059, 0.98431373), TextSize = 17, FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal), AutoButtonColor = false}, {}},
        [55] = {54, "UICorner", "UICorner", {CornerRadius = UDim.new(0, 9)}, {}},
        [56] = {4, "Frame", "Purchase", {AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.new(0.098039217, 0.10196079, 0.12156863), BorderSizePixel = 0, Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 458, 0, 287)}, {}},
        [57] = {56, "UICorner", "UICorner", {CornerRadius = UDim.new(0, 17)}, {}},
        [58] = {56, "UIStroke", "UIStroke", {Color = Color3.new(0.15294118, 0.15686275, 0.17254902)}, {}},
        [59] = {56, "UIScale", "PanelScale", {}, {}},
        [60] = {56, "TextLabel", "Title", {BackgroundTransparency = 1, Position = UDim2.new(0, 21, 0, 12), Size = UDim2.new(0, 305, 0, 35), Text = "Buy item", TextColor3 = Color3.new(0.83529413, 0.84313726, 0.86666667), TextSize = 24, TextXAlignment = Enum.TextXAlignment.Left, FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)}, {}},
        [61] = {56, "TextButton", "Close", {BackgroundTransparency = 1, Position = UDim2.new(0, 409, 0, 12), Size = UDim2.new(0, 32, 0, 32), Text = "", AutoButtonColor = false}, {}},
        [62] = {61, "Frame", "Frame", {AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.new(0.97254902, 0.97647059, 0.98431373), BorderSizePixel = 0, Position = UDim2.new(0, 16, 0, 16), Rotation = 45, Size = UDim2.new(0, 18, 0, 1)}, {}},
        [63] = {62, "UICorner", "UICorner", {CornerRadius = UDim.new(0, 2)}, {}},
        [64] = {61, "Frame", "Frame", {AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.new(0.97254902, 0.97647059, 0.98431373), BorderSizePixel = 0, Position = UDim2.new(0, 16, 0, 16), Rotation = 135, Size = UDim2.new(0, 18, 0, 1)}, {}},
        [65] = {64, "UICorner", "UICorner", {CornerRadius = UDim.new(0, 2)}, {}},
        [66] = {56, "TextLabel", "DemoNotice", {AnchorPoint = Vector2.new(0.5, 0), BackgroundColor3 = Color3.new(0.11372549, 0.1254902, 0.17254902), BackgroundTransparency = 0.10000000149011612, Position = UDim2.new(0.5, 0, 1, 7), Size = UDim2.new(0, 244, 0, 22), ZIndex = 2, Text = "", Visible = false, TextColor3 = Color3.new(0.96862745, 0.96078432, 1), TextSize = 11, FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)}, {}},
        [67] = {66, "UICorner", "UICorner", {CornerRadius = UDim.new(0, 11)}, {}},
        [68] = {56, "Frame", "Balance", {BackgroundTransparency = 1, Position = UDim2.new(0, 259, 0, 13), Size = UDim2.new(0, 139, 0, 32)}, {}},
        [69] = {68, "ImageLabel", "BalanceIcon", {BackgroundTransparency = 1, LayoutOrder = 1, Size = UDim2.new(0, 26, 0, 26), Image = "rbxassetid://14873486138", ScaleType = Enum.ScaleType.Fit}, {}},
        [70] = {68, "TextLabel", "Amount", {AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, LayoutOrder = 2, Size = UDim2.new(0, 0, 0, 32), Text = "7,451", TextColor3 = Color3.new(0.97254902, 0.97647059, 0.98431373), TextSize = 17, TextXAlignment = Enum.TextXAlignment.Left, FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)}, {}},
        [71] = {68, "UIListLayout", "UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Right, VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 1)}, {}},
        [72] = {56, "TextLabel", "DefaultIcon", {BackgroundColor3 = Color3.new(0.1882353, 0.19215687, 0.21176471), Position = UDim2.new(0, 21, 0, 58), Size = UDim2.new(0, 72, 0, 72), Text = "🚀", TextColor3 = Color3.new(0.97254902, 0.97647059, 0.98431373), TextSize = 33, FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)}, {}},
        [73] = {72, "UIStroke", "UIStroke", {ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = Color3.new(0.87450981, 0.29411766, 0.015686275), Thickness = 1.5}, {}},
        [74] = {72, "ImageLabel", "ProductImage", {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), ScaleType = Enum.ScaleType.Fit}, {}},
        [75] = {56, "TextLabel", "ItemName", {BackgroundTransparency = 1, Position = UDim2.new(0, 101, 0, 74), Size = UDim2.new(0, 330, 0, 42), Text = "Rocket", TextColor3 = Color3.new(0.97254902, 0.97647059, 0.98431373), TextSize = 18, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)}, {}},
        [76] = {56, "ImageLabel", "PriceIcon", {BackgroundTransparency = 1, Position = UDim2.new(0, 99, 0, 94), Size = UDim2.new(0, 26, 0, 26), Image = "rbxassetid://14873486138", ScaleType = Enum.ScaleType.Fit}, {}},
        [77] = {56, "TextLabel", "Price", {BackgroundTransparency = 1, Position = UDim2.new(0, 124, 0, 95), Size = UDim2.new(0, 309, 0, 24), Text = "50", TextColor3 = Color3.new(0.97254902, 0.97647059, 0.98431373), TextSize = 16, TextXAlignment = Enum.TextXAlignment.Left, FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)}, {}},
        [78] = {56, "TextButton", "Buy", {BackgroundColor3 = Color3.new(0.2, 0.37254903, 1), Position = UDim2.new(0, 21, 0, 170), Size = UDim2.new(0, 416, 0, 40), Text = "Buy", TextColor3 = Color3.new(0.97254902, 0.97647059, 0.98431373), TextSize = 17, TextTransparency = 1, FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal), AutoButtonColor = false}, {}},
        [79] = {78, "UICorner", "UICorner", {CornerRadius = UDim.new(0, 9)}, {}},
        [80] = {78, "Frame", "Fill", {BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Size = UDim2.new(1, 0, 1, 0)}, {}},
        [81] = {80, "UICorner", "UICorner", {}, {}},
        [82] = {80, "TextLabel", "Caption", {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), ZIndex = 2, Text = "Buy", TextColor3 = Color3.new(0.97254902, 0.97647059, 0.98431373), TextSize = 17, FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)}, {}},
        [83] = {80, "UIGradient", "UIGradient", {Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.2, 0.37254903, 1)), ColorSequenceKeypoint.new(0.40900001, Color3.new(0.2, 0.37254903, 1)), ColorSequenceKeypoint.new(0.41100001, Color3.new(0.14901961, 0.23921569, 0.56078434)), ColorSequenceKeypoint.new(1, Color3.new(0.14901961, 0.23921569, 0.56078434))})}, {}},
        [84] = {80, "Frame", "Hover", {BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 1, 0)}, {}},
        [85] = {84, "UICorner", "UICorner", {}, {}},
        [86] = {78, "TextLabel", "DisabledCaption", {BackgroundColor3 = Color3.new(0.20392157, 0.21176471, 0.25098041), Size = UDim2.new(1, 0, 1, 0), Visible = false, Text = "Insufficient demo balance", TextColor3 = Color3.new(0.97254902, 0.97647059, 0.98431373), TextSize = 17, FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)}, {}},
        [87] = {86, "UICorner", "UICorner", {CornerRadius = UDim.new(0, 9)}, {}},
        [88] = {78, "TextLabel", "PendingCaption", {BackgroundColor3 = Color3.new(0.14901961, 0.23921569, 0.55686277), Size = UDim2.new(1, 0, 1, 0), Visible = false, Text = "Buy", TextColor3 = Color3.new(0.56470591, 0.61960787, 0.81176472), TextSize = 17, FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)}, {}},
        [89] = {88, "UICorner", "UICorner", {}, {}},
        [90] = {56, "Frame", "PlusInfo", {BackgroundTransparency = 1, Position = UDim2.new(0, 21, 0, 222), Size = UDim2.new(0, 416, 0, 44)}, {}},
        [91] = {90, "UICorner", "UICorner", {}, {}},
        [92] = {90, "UIStroke", "UIStroke", {Color = Color3.new(0.18431373, 0.1882353, 0.22352941), Thickness = 1.5}, {}},
        [93] = {90, "ImageLabel", "PremiumIcon", {BackgroundTransparency = 1, Position = UDim2.new(0, 14, 0, 13), Size = UDim2.new(0, 18, 0, 18), Image = "rbxassetid://126540142153628", ScaleType = Enum.ScaleType.Fit}, {}},
        [94] = {90, "TextLabel", "PlusMessage", {BackgroundTransparency = 1, Position = UDim2.new(0, 39, 0, 0), Size = UDim2.new(0, 305, 0, 44), Text = "Get 10% off with Roblox Plus", TextColor3 = Color3.new(0.97254902, 0.97647059, 0.98431373), TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)}, {}},
        [95] = {90, "TextLabel", "NewBadge", {BackgroundColor3 = Color3.new(0.96862745, 0.96862745, 0.97254902), Position = UDim2.new(0, 354, 0, 10), Size = UDim2.new(0, 50, 0, 24), Text = "New", TextColor3 = Color3.new(0.10588235, 0.10980392, 0.1254902), TextSize = 13, FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)}, {}},
        [96] = {95, "UICorner", "UICorner", {CornerRadius = UDim.new(0, 12)}, {}},
        [97] = {5, "TextButton", "RefreshImages", {BackgroundColor3 = Color3.new(0.12941177, 0.13333334, 0.22352941), Position = UDim2.new(0, 22, 0, 400), Size = UDim2.new(0, 366, 0, 30), Text = "Обновить список", TextColor3 = Color3.new(0.96862745, 0.96078432, 1), TextSize = 13, FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)}, {}},
        [98] = {97, "UICorner", "UICorner", {CornerRadius = UDim.new(0, 9)}, {}},
        [99] = {5, "ScrollingFrame", "ImageList", {BackgroundColor3 = Color3.new(0.12941177, 0.13333334, 0.22352941), BackgroundTransparency = 0.3, Position = UDim2.new(0, 22, 0, 440), Size = UDim2.new(0, 366, 0, 100), CanvasSize = UDim2.new(0, 0, 0, 0), ScrollBarThickness = 4, BorderSizePixel = 0}, {}},
        [100] = {99, "UICorner", "UICorner", {CornerRadius = UDim.new(0, 8)}, {}},
        [101] = {99, "UIListLayout", "UIListLayout", {Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, HorizontalAlignment = Enum.HorizontalAlignment.Center}, {}},
        [102] = {5, "Frame", "GamesPanel", {BackgroundColor3 = Color3.new(0.1, 0.1, 0.15), BorderSizePixel = 0, Position = UDim2.new(1, 10, 0, 80), Size = UDim2.new(0, 160, 0, 200)}, {}},
        [103] = {102, "UICorner", "UICorner", {CornerRadius = UDim.new(0, 8)}, {}},
        [104] = {102, "UIStroke", "UIStroke", {Color = Color3.new(0.3, 0.3, 0.4), Thickness = 1}, {}},
        [105] = {102, "TextLabel", "GamesTitle", {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 24), Text = "Игры", TextColor3 = Color3.new(0.9, 0.9, 0.95), TextSize = 13, FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)}, {}},
        [106] = {102, "ScrollingFrame", "GamesList", {BackgroundTransparency = 1, Position = UDim2.new(0, 4, 0, 26), Size = UDim2.new(1, -8, 1, -30), CanvasSize = UDim2.new(0, 0, 0, 0), ScrollBarThickness = 4, BorderSizePixel = 0}, {}},
        [107] = {106, "UIListLayout", "UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, {}},
        [108] = {106, "TextButton", "BloxFruitsRow", {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 24), Text = "", AutoButtonColor = false}, {}},
        [109] = {108, "Frame", "BloxFruitsCheckbox", {BackgroundColor3 = Color3.new(0.15, 0.15, 0.2), BorderSizePixel = 0, Position = UDim2.new(0, 2, 0, 2), Size = UDim2.new(0, 18, 0, 18)}, {}},
        [110] = {109, "UICorner", "UICorner", {CornerRadius = UDim.new(0, 3)}, {}},
        [111] = {109, "UIStroke", "UIStroke", {Color = Color3.new(0.4, 0.4, 0.5), Thickness = 1}, {}},
        [112] = {109, "TextLabel", "Check", {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), Text = "", TextColor3 = Color3.fromRGB(100, 220, 100), TextSize = 12, FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)}, {}},
        [113] = {108, "TextLabel", "Label", {BackgroundTransparency = 1, Position = UDim2.new(0, 24, 0, 0), Size = UDim2.new(1, -24, 1, 0), Text = "Blox Fruits", TextColor3 = Color3.new(0.95, 0.95, 1), TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)}, {}},
    }

    local objects = {}
    for index, definition in ipairs(layout) do
        local parent, className, name, properties, attributes = table.unpack(definition)
        local item = Instance.new(className)
        item.Name = name
        for property, value in properties do
            if property ~= "ScreenInsets" then
                item[property] = value
            end
        end
        if properties.ScreenInsets then
            item.ScreenInsets = properties.ScreenInsets
        end
        for attribute, value in attributes do
            item:SetAttribute(attribute, value)
        end
        item.Parent = objects[parent]
        objects[index] = item
    end

    local screen = objects[1]
    screen.ModalCanvas.Visible = false
    screen.Parent = playerGui
    return screen
end

local function defineImageSources()
    local ImageSources = {}

    local function validId(id)
        return id and #id <= 20 and id:find("[1-9]") ~= nil
    end

    local function imageAsset(value)
        local id = value:match("^(%d+)$") or value:match("^rbxassetid://(%d+)$")
        if validId(id) then
            return "rbxassetid://" .. id
        end
        return nil
    end

    local function pathId(path, prefix)
        return path:match("^" .. prefix .. "(%d+)$") or path:match("^" .. prefix .. "(%d+)/")
    end

    function ImageSources.resolve(value)
        if value == "" then
            return ""
        end

        local asset = imageAsset(value)
        if asset then
            return asset
        end

        -- Local file from executor workspace (getcustomasset)
        local getcustom = getcustomasset or getsynasset
        if getcustom and (value:lower():match("%.jpg$") or value:lower():match("%.jpeg$") or value:lower():match("%.png$")) then
            local ok, customAsset = pcall(getcustom, value)
            if ok and customAsset and customAsset ~= "" then
                return customAsset
            end
        end

        local protocol, host, tail = value:match("^(https?)://([%w.%-]+)(/[^%s]*)$")
        if not host then
            return nil, "InvalidIcon"
        end

        host = host:lower()
        local path = tail:match("^[^?#]*")
        local query = tail:match("%?([^#]*)") or ""
        local queryId = ("&" .. query .. "&"):match("&id=(%d+)&")
        local id
        if host == "www.roblox.com" or host == "roblox.com" then
            id = pathId(path, "/game%-pass/")
            if validId(id) then
                return "rbxthumb://type=GamePass&id=" .. id .. "&w=150&h=150"
            end

            if path == "/asset/" or path == "/asset" then
                id = queryId
            else
                id = pathId(path, "/library/")
            end
        elseif host == "create.roblox.com" then
            id = pathId(path, "/store/asset/")
        elseif host == "assetdelivery.roblox.com" and (path == "/v1/asset/" or path == "/v1/asset") then
            id = queryId
        end
        if validId(id) then
            return "rbxthumb://type=Asset&id=" .. id .. "&w=150&h=150"
        end

        if protocol == "https" then
            local mapped = externalLinks[value]
            if type(mapped) == "string" then
                return imageAsset(mapped), "InvalidIcon"
            end
            return nil, "UnregisteredImageLink"
        end
        return nil, "InvalidIcon"
    end

    return ImageSources
end

local gui = createGui()
local imageSources = defineImageSources()

local GuiService = game:GetService("GuiService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local canvas = gui.ModalCanvas
local shell = canvas.Modal
local settings = shell.Settings
local purchase = shell.Purchase
local success = shell.Success

local MAX_AMOUNT = 999999999
local PURCHASE_DELAY = 0.5
local HOVER_TIME = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local restPosition = shell.Position
local slidePosition = restPosition + UDim2.fromOffset(0, 6)
local successStartPosition = restPosition + UDim2.fromOffset(0, 3)
local openTransparency = canvas.GroupTransparency
local panelTransparency = shell.GroupTransparency
local panelScales = {
    [settings] = settings.PanelScale.Scale,
    [purchase] = purchase.PanelScale.Scale,
    [success] = success.PanelScale.Scale,
}
local activePanel
local pendingPurchase

canvas.GroupTransparency = 1
canvas.Visible = false
for panel in pairs(panelScales) do
    panel.Visible = false
end

local function fit()
    if not activePanel then
        return
    end
    local available = canvas.AbsoluteSize
    local size = activePanel.Size
    local width = math.max(1, size.X.Scale * available.X + size.X.Offset)
    local height = math.max(1, size.Y.Scale * available.Y + size.Y.Offset)
    local preferredScale = panelScales[activePanel]
    local fitScale = math.min(preferredScale, (available.X - 32) / width, (available.Y - 62) / height)
    local shortSide = math.min(available.X, available.Y)
    local longSide = math.max(available.X, available.Y)
    local touchWithoutKeyboard = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
    local compact = shortSide <= 600 or (touchWithoutKeyboard and longSide >= shortSide * 1.65)
    activePanel.PanelScale.Scale = math.max(0.1, fitScale * (if compact then 0.92 else 1))
end
canvas:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)

local opacityTween
local slideTween
local panelTween
local fillTween
local fillGradient = purchase.Buy.Fill:FindFirstChildOfClass("UIGradient")

local function stopFill()
    if fillTween then
        fillTween:Cancel()
        fillTween = nil
    end
end

local function startFill()
    stopFill()
    -- The color boundary in the Buy gradient is at 41% of its width.
    fillGradient.Offset = Vector2.new(-0.411, 0)
    fillTween = TweenService:Create(fillGradient, TweenInfo.new(2.7, Enum.EasingStyle.Linear), {
        Offset = Vector2.new(0.591, 0),
    })
    fillTween:Play()
end

local function animate(open, replayPanel)
    if opacityTween then
        opacityTween:Cancel()
        slideTween:Cancel()
    end
    if panelTween then
        panelTween:Cancel()
        panelTween = nil
    end

    local timing = TweenInfo.new(if open then 0.17 else 0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    opacityTween = TweenService:Create(canvas, timing, { GroupTransparency = if open then openTransparency else 1 })
    slideTween = TweenService:Create(shell, timing, {
        Position = if open then restPosition else slidePosition,
    })
    local thisTween = opacityTween
    if not open then
        thisTween.Completed:Once(function(state)
            if state == Enum.PlaybackState.Completed and opacityTween == thisTween and not activePanel then
                canvas.Visible = false
            end
        end)
    end
    opacityTween:Play()
    slideTween:Play()
    if replayPanel then
        panelTween = TweenService:Create(shell, timing, { GroupTransparency = panelTransparency })
        panelTween:Play()
    end
end

local function cancelPendingPurchase()
    if pendingPurchase then
        task.cancel(pendingPurchase)
        pendingPurchase = nil
    end
end

local function close()
    if not activePanel then
        return
    end
    local focused = UserInputService:GetFocusedTextBox()
    if focused and focused:IsDescendantOf(activePanel) then
        focused:ReleaseFocus()
    end
    activePanel = nil
    cancelPendingPurchase()
    stopFill()
    animate(false)
end

local function show(panel)
    if panel ~= purchase then
        cancelPendingPurchase()
        stopFill()
    end
    local replayPanel = panel == success and activePanel == purchase
    if replayPanel then
        shell.Position = successStartPosition
    elseif not canvas.Visible then
        shell.Position = slidePosition
    end
    shell.GroupTransparency = if replayPanel then 1 else panelTransparency
    activePanel = panel
    for option in pairs(panelScales) do
        option.Visible = option == panel
    end
    canvas.Visible = true
    fit()
    animate(true, replayPanel)
end

local function formatAmount(amount)
    return (tostring(amount):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
end

local function amountFrom(value)
    local clean = value:gsub("%s", "")
    if not clean:match("^%d+$") then
        return nil
    end
    local number = tonumber(clean)
    if number and number <= MAX_AMOUNT then
        return number
    end
    return nil
end

local function trim(value)
    return value:match("^%s*(.-)%s*$")
end

local nameBox = settings.ItemName
local priceBox = settings.Price
local iconBox = settings.IconId
local balanceBox = settings.StartingBalance
local message = settings.Validation

local function fetchLocalImages()
    local listfiles = listfiles or function() return {} end
    local files = {}
    local ok, result = pcall(function()
        return listfiles("") or listfiles(".") or listfiles() or {}
    end)
    if ok and type(result) == "table" then
        files = result
    end
    local images = {}
    for _, path in ipairs(files) do
        local name = path:match("([^/\\]+)$") or path
        if name:lower():match("%.jpg$") or name:lower():match("%.jpeg$") or name:lower():match("%.png$") then
            table.insert(images, {name = name, path = name})
        end
    end
    return images
end

local function updateImageList()
    local list = settings.ImageList
    for _, child in ipairs(list:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end
    local images = fetchLocalImages()
    for _, img in ipairs(images) do
        local btn = Instance.new("TextButton")
        btn.Name = img.name
        btn.Size = UDim2.new(1, -10, 0, 24)
        btn.BackgroundColor3 = Color3.new(0.15, 0.15, 0.25)
        btn.Text = img.name
        btn.TextColor3 = Color3.new(0.96862745, 0.96078432, 1)
        btn.TextSize = 12
        btn.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
        btn.AutoButtonColor = true
        btn.Parent = list
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 4)
        corner.Parent = btn
        btn.Activated:Connect(function()
            iconBox.Text = img.path
        end)
    end
    list.CanvasSize = UDim2.new(0, 0, 0, math.max(100, #images * 26))
end

settings.RefreshImages.Activated:Connect(updateImageList)

local function readSettings()
    local name = trim(nameBox.Text)
    local price = amountFrom(priceBox.Text)
    local balance = amountFrom(balanceBox.Text)
    local icon = trim(iconBox.Text)
    local nameLength = utf8.len(name)
    if not nameLength or nameLength < 1 or nameLength > 48 then
        return nil, "InvalidName"
    end
    if price == nil or balance == nil then
        return nil, "InvalidAmounts"
    end
    local image, imageError = imageSources.resolve(icon)
    if image == nil then
        return nil, imageError
    end
    return {
        name = name,
        price = price,
        icon = icon,
        image = image,
        startingBalance = balance,
        balance = balance,
        bloxFruits = config and config.bloxFruits or false,
    }
end

local config = readSettings() or { name = "Rocket", price = 50, startingBalance = 7451, balance = 7451, icon = "", image = "", bloxFruits = false }

local gamesPanel = settings:FindFirstChild("GamesPanel")
local gamesList = gamesPanel and gamesPanel:FindFirstChild("GamesList")
local bloxRow = gamesList and gamesList:FindFirstChild("BloxFruitsRow")
local bloxCheckbox = bloxRow and bloxRow:FindFirstChild("BloxFruitsCheckbox")
local bloxCheck = bloxCheckbox and bloxCheckbox:FindFirstChild("Check")

warn("[PurchaseDemo] GamesPanel:", gamesPanel ~= nil, "Row:", bloxRow ~= nil, "Check:", bloxCheck ~= nil)

local giftEnabled = false

local function updateBloxCheckbox()
    if bloxCheck then
        bloxCheck.Text = giftEnabled and "✓" or ""
    end
end

if bloxRow and bloxRow:IsA("GuiButton") then
    bloxRow.Activated:Connect(function()
        giftEnabled = not giftEnabled
        config.bloxFruits = giftEnabled
        updateBloxCheckbox()
        warn("[PurchaseDemo] Blox Fruits =", giftEnabled)
    end)
else
    warn("[PurchaseDemo] BloxFruitsRow is not a button!")
end

updateBloxCheckbox()

-- Make games list scrollable
if gamesList then
    local layout = gamesList:FindFirstChildOfClass("UIListLayout")
    if layout then
        layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            gamesList.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 4)
        end)
        gamesList.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 4)
    end
end

local function openSettings()
    nameBox.Text = config.name
    priceBox.Text = tostring(config.price)
    iconBox.Text = config.icon
    balanceBox.Text = tostring(config.startingBalance)
    message.Text = ""
    show(settings)
end

settings.Save.Activated:Connect(function()
    if activePanel ~= settings then
        return
    end
    local savedConfig, errorAttribute = readSettings()
    if not savedConfig then
        message.Text = message:GetAttribute(errorAttribute)
        return
    end
    config = savedConfig
    close()
end)

local confirmation = success.Confirmation
local confirmationTemplate = confirmation.Text
local icon = purchase.DefaultIcon
local productImage = icon.ProductImage
local buy = purchase.Buy
local done = success.Done

-- Create a dedicated overlay ImageLabel that sits on top of the icon area
local overlayIcon = Instance.new("ImageLabel")
overlayIcon.Name = "OverlayIcon"
overlayIcon.BackgroundTransparency = 1
overlayIcon.Size = icon.Size
overlayIcon.Position = icon.Position
overlayIcon.ZIndex = 10
overlayIcon.ScaleType = Enum.ScaleType.Fit
overlayIcon.Visible = false
overlayIcon.Parent = purchase

local function applyIcon(image)
    if image and image ~= "" then
        overlayIcon.Image = image
        overlayIcon.Visible = true
        icon.Visible = false
    else
        overlayIcon.Visible = false
        icon.Visible = true
        icon.Text = "🚀"
    end
end

local function bindHover(button, target, property, normalValue, hoverValue)
    local tween
    local function cancelTween()
        if tween then
            tween:Cancel()
            tween = nil
        end
    end

    local function update(hovered)
        cancelTween()
        tween = TweenService:Create(target, HOVER_TIME, {
            [property] = if hovered and button.Interactable then hoverValue else normalValue,
        })
        tween:Play()
    end

    button.MouseEnter:Connect(function()
        update(true)
    end)
    button.MouseLeave:Connect(function()
        update(false)
    end)
    return function()
        cancelTween()
        target[property] = normalValue
    end
end

local resetBuyHover = bindHover(buy, buy.Fill.Hover, "BackgroundTransparency", 1, 0.96)
local doneColor = done.BackgroundColor3
local resetDoneHover = bindHover(done, done, "BackgroundColor3", doneColor, doneColor:Lerp(Color3.new(1, 1, 1), 0.04))

local function showGiftSuccess()
    local giftGui = Instance.new("ScreenGui")
    giftGui.Name = "GiftSuccess"
    giftGui.DisplayOrder = 50
    giftGui.ResetOnSpawn = false
    giftGui.Parent = playerGui

    local canvas = Instance.new("CanvasGroup")
    canvas.Name = "GiftCanvas"
    canvas.AnchorPoint = Vector2.new(0.5, 0)
    canvas.Position = UDim2.new(0.5, 0, 0, -40)
    canvas.Size = UDim2.new(0, 280, 0, 36)
    canvas.BackgroundTransparency = 1
    canvas.GroupTransparency = 1
    canvas.Parent = giftGui

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = "Gift sent successfully!"
    label.TextColor3 = Color3.fromRGB(80, 180, 80)
    label.TextSize = 16
    label.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
    label.Parent = canvas

    local TweenService = game:GetService("TweenService")
    local appear = TweenService:Create(canvas, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.5, 0, 0, 12),
        GroupTransparency = 0
    })
    appear:Play()

    task.delay(1.8, function()
        local disappear = TweenService:Create(canvas, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Position = UDim2.new(0.5, 0, 0, -40),
            GroupTransparency = 1
        })
        disappear:Play()
        disappear.Completed:Once(function()
            giftGui:Destroy()
        end)
    end)
end

local function handleBloxFruitsGift()
    warn("[PurchaseDemo] handleBloxFruitsGift called, giftEnabled =", giftEnabled)
    if not giftEnabled then return end

    -- Search for GiftWindow and ViewportOverlay more thoroughly
    local function findGui(name)
        local found = playerGui:FindFirstChild(name, true)
        if not found then
            for _, child in ipairs(playerGui:GetChildren()) do
                if child.Name == name then return child end
                local nested = child:FindFirstChild(name, true)
                if nested then return nested end
            end
        end
        return found
    end

    local giftWindow = findGui("GiftWindow")
    local viewportOverlay = findGui("ViewportOverlay")

    warn("[PurchaseDemo] GiftWindow found:", giftWindow ~= nil, "ViewportOverlay found:", viewportOverlay ~= nil)

    if giftWindow then
        warn("[PurchaseDemo] Disabling GiftWindow:", giftWindow:GetFullName())
        pcall(function()
            giftWindow.Enabled = false
            giftWindow.Visible = false
        end)
        -- also try parent ScreenGui if it's a child
        local parent = giftWindow.Parent
        while parent and parent ~= playerGui do
            if parent:IsA("ScreenGui") or parent:IsA("LayerCollector") then
                pcall(function()
                    parent.Enabled = false
                end)
                warn("[PurchaseDemo] Also disabled parent:", parent:GetFullName())
                break
            end
            parent = parent.Parent
        end
    else
        warn("[PurchaseDemo] GiftWindow NOT FOUND")
    end

    if viewportOverlay then
        pcall(function()
            if viewportOverlay:IsA("GuiObject") or viewportOverlay:IsA("LayerCollector") then
                viewportOverlay.Enabled = false
            end
        end)
    end

    giftEnabled = false
    config.bloxFruits = false
    updateBloxCheckbox()

    showGiftSuccess()
end

local function openPurchase()
    purchase.Balance.Amount.Text = formatAmount(config.balance)
    purchase.ItemName.Text = config.name
    purchase.Price.Text = formatAmount(config.price)

    local img = config.image or ""
    warn("[PurchaseDemo] config.image =", img)
    applyIcon(img)

    local affordable = config.balance >= config.price
    resetBuyHover()
    buy.Interactable = affordable
    buy.PendingCaption.Visible = false
    buy.Fill.Visible = affordable
    buy.DisabledCaption.Visible = not affordable
    if affordable then
        startFill()
    end
    show(purchase)
end

buy.Activated:Connect(function()
    if activePanel ~= purchase or pendingPurchase or config.balance < config.price then
        return
    end

    buy.Interactable = false
    buy.Fill.Visible = false
    buy.PendingCaption.Visible = true
    stopFill()
    resetBuyHover()

    pendingPurchase = task.delay(PURCHASE_DELAY, function()
        pendingPurchase = nil
        if activePanel ~= purchase then
            return
        end
        config.balance -= config.price
        confirmation.Text = (confirmationTemplate:gsub("{item}", function()
            return config.name
        end))
        resetDoneHover()
        show(success)
        handleBloxFruitsGift()
        -- Close the purchase UI after a short moment so the gift notification is visible
        task.delay(0.6, function()
            if activePanel == success then
                close()
            end
        end)
    end)
end)

settings.Close.Activated:Connect(close)
purchase.Close.Activated:Connect(close)
success.Close.Activated:Connect(close)
success.Done.Activated:Connect(close)

UserInputService.InputBegan:Connect(function(input)
    local key = input.KeyCode
    local settingsKey = key == Enum.KeyCode.Eight or key == Enum.KeyCode.KeypadEight
    local purchaseKey = key == Enum.KeyCode.Nine or key == Enum.KeyCode.KeypadNine
    if not settingsKey and not purchaseKey then
        return
    end

    -- Number keys may also be handled by the inventory.
    if UserInputService:GetFocusedTextBox() or GuiService.MenuIsOpen then
        return
    end

    if purchaseKey then
        if activePanel ~= purchase then
            openPurchase()
        end
    elseif activePanel == settings then
        close()
    else
        openSettings()
    end
end)

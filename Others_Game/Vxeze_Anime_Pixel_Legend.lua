--[ https://discord.com/channels/1548322640236908568/1552961403826999367/1587814752359424246
local function fn()
	local ReplicatedStorage, RunService, TeleportService, HttpService, CoreGui, localPlayer, genv, vxezeAPLToken, v
	local fn2, fn3, fn4, remotes, tbl
	local fn5, fn6, fn7, tbl2, object, str, fn8, config
	local state

	do
		local Players = game:GetService("Players")
		ReplicatedStorage = game:GetService("ReplicatedStorage")
		RunService = game:GetService("RunService")
		game:GetService("UserInputService")
		TeleportService = game:GetService("TeleportService")
		HttpService = game:GetService("HttpService")
		game:GetService("Stats")
		CoreGui = game:GetService("CoreGui")
		localPlayer = Players.LocalPlayer

		if getgenv then
			genv = getgenv() or _G
		else
			genv = _G
		end

		vxezeAPLToken = {}
		genv.VxezeAPLToken = vxezeAPLToken

		if not (type(genv.VxezeAPL) ~= "table" or type(genv.VxezeAPL.Destroy) ~= "function") then
			pcall(genv.VxezeAPL.Destroy)
		elseif type(genv.VxezeAPL) == "function" then
			pcall(genv.VxezeAPL)
		end

		local function fn9(result)
			local chunk, v2 = loadstring(result)
			if chunk then
				return chunk, v2
			end

			if not (tostring(v2):find("Out of local registers", 1, true)) then
				return chunk, v2
			end
			local str2 = "local __VxezeHoist = {}\n" .. result

			for i = 1, 40 do
				local match = tostring(v2):match("allocate ([%w_]+): exceeded")
				if not match then
					break
				end
				local str3 = "__VxezeHoist." .. match
				if (select(2, str2:gsub("%f[%w_]local function " .. match .. "%f[^%w_]", ""))) + (select(2, str2:gsub("%f[%w_]local " .. match .. "%s*=", ""))) ~= 1 then
					break
				end
				str2 = str2:gsub("%f[%w_]local function " .. match .. "%f[^%w_]", "function " .. str3):gsub("%f[%w_]local " .. match .. "(%s*=)", str3 .. "%1"):gsub("([^%w_%.:])" .. match .. "%f[^%w_]", "%1" .. str3)
				local chunk2
				chunk2, v2 = loadstring(str2)
				if chunk2 then
					return chunk2
				end
			end

			return nil, v2
		end

		local function fn10()
			local function httpGetAsync()
				return game:HttpGetAsync("https://raw.githubusercontent.com/angeryy-tvy/Fluent-Port-Vxeze/refs/heads/main/VxezePortV2.lua")
			end

			local ok, result = pcall(httpGetAsync)

			if not (ok and not (type(result) ~= "string" or #result < 100)) then
				local function httpGet()
					return game:HttpGet("https://raw.githubusercontent.com/angeryy-tvy/Fluent-Port-Vxeze/refs/heads/main/VxezePortV2.lua")
				end

				ok, result = pcall(httpGet)
			end

			if not (ok and not (type(result) ~= "string" or #result < 100)) then
				error("[VxezeAPL] Failed to download VxezePortV2.lua: " .. tostring(result), 0)
			end

			local v2, v3 = fn9(result)

			if not v2 then
				error("[VxezeAPL] UI library failed to compile: " .. tostring(v3), 0)
			end

			local v4 = table.pack(v2())
			return table.unpack(v4, 1, v4.n)
		end

		v = fn10()

		fn2 = function(arg, ...)
			if type(arg) ~= "function" then
				return false, "not a function"
			end
			local v2 = table.pack(...)
			local v3 = nil

			task.spawn(function()
				v3 = table.pack(pcall(arg, table.unpack(v2, 1, v2.n)))
			end)

			if v3 then
				return table.unpack(v3, 1, v3.n)
			end
			return false, "yielded"
		end

		fn3 = function(arg)
			if typeof(arg) ~= "Instance" then
				return nil
			end
			local ok, result = pcall(require, arg)
			if ok then
				return result
			end
			local v2 = getthreadidentity or get_thread_identity
			local v3 = setthreadidentity

			if not v3 then
				v3 = set_thread_identity
				if not v3 then
					return nil
				end
			end

			local skip = false
			local n

			if v2 then
				n = v2()

				if n then
					skip = true
				end
			end

			if not skip then
				n = 8
			end

			pcall(v3, 2)
			local ok2, result2 = pcall(require, arg)
			pcall(v3, n)
			if ok2 then
				return result2
			end
			return nil
		end

		if type(v) == "table" and type(v.AddTranslations) == "function" then
			v:AddTranslations("vi", {
				Home = "Trang chủ",
				["Global Chat"] = "Chat chung",
				Combat = "Chiến đấu",
				["Battle & Farm"] = "Trận đấu & Farm",
				Modes = "Chế độ",
				["Units & Gacha"] = "Tướng & Gacha",
				["Summon & Upgrades"] = "Triệu hồi & Nâng cấp",
				["Crests, Pets & Gear"] = "Ấn, Pet & Trang bị",
				["Passive & Shop"] = "Treo máy & Cửa hàng",
				["Claims & Tavern"] = "Nhận thưởng & Quán rượu",
				["Ramen & Shops"] = "Mì Ramen & Shop",
				System = "Hệ thống",
				["AFK & Performance"] = "Chống AFK & Tối ưu",
				Interface = "Giao diện",
				Config = "Cấu hình",
				Session = "Phiên chạy",
				["Live Status"] = "Trạng thái trực tiếp",
				["Combat Automation"] = "Tự động chiến đấu",
				["Infinite & Recovery"] = "Vô tận & Hồi sinh",
				["Mode Coordinator"] = "Điều phối chế độ",
				["Story Mode"] = "Cốt truyện (Story)",
				["Dungeon Solver"] = "Hầm ngục (Dungeon)",
				["Rush, Raid & Arena"] = "Boss Rush, Raid & Đấu trường",
				["Auto Summon"] = "Tự động triệu hồi",
				["Unit Progression"] = "Nâng cấp tướng",
				["Crests & Pets"] = "Ấn & Thú cưng",
				["Gear Manager"] = "Quản lý trang bị",
				["Auto Claim & Codes"] = "Tự nhận thưởng & Code",
				["Smart Tavern"] = "Quán rượu thông minh",
				["Ramen Kitchen"] = "Bếp mì Ramen",
				["Token Shops & Auction"] = "Shop Xu & Đấu giá",
				["Anti-AFK & Server"] = "Chống AFK & Máy chủ",
				["Visuals & FPS Boost"] = "Hiển thị & Tăng FPS",
				Gems = "Đá quý (Gems)",
				["Gems / hr"] = "Gems / giờ",
				["Wave / Best"] = "Ải / Kỷ lục",
				["Active Mode"] = "Chế độ đang chạy",
				["World Boss"] = "Boss Thế giới",
				["Keys & Bags"] = "Chìa khóa & Túi",
				["Ramen Buff"] = "Buff mì Ramen",
				Tavern = "Quán rượu",
				["Session time"] = "Thời gian chạy",
				Mode = "Chế độ",
				Target = "Mục tiêu",
				["Auto battle speed"] = "Tự chỉnh tốc độ trận",
				["Battle speed"] = "Tốc độ trận",
				["Auto ultimate (Game setting)"] = "Tự bật Tuyệt kỹ (Cài đặt game)",
				["Smart focus target"] = "Tự khóa mục tiêu thông minh",
				["Target priority"] = "Ưu tiên mục tiêu",
				["Auto special (Manual mode)"] = "Tự tung chiêu (Chế độ tay)",
				["Save ultimate for boss"] = "Giữ Tuyệt kỹ cho Boss",
				["Auto gear ability"] = "Tự kích hoạt kỹ năng Trang bị",
				["Infinite wave reset"] = "Tự reset ải Vô tận",
				["Reset after wave"] = "Reset sau ải số",
				["Pause infinite farm"] = "Tạm dừng farm Vô tận",
				["Apply Pause/Resume Now"] = "Áp dụng Tạm dừng/Tiếp tục",
				["Auto revive / retry"] = "Tự hồi sinh / Chơi lại",
				["Revive action"] = "Hành động khi thua",
				["Secret boss action"] = "Xử lý Secret Boss",
				["Enable mode coordinator"] = "Bật Điều phối chế độ",
				["Auto World Boss interrupt"] = "Tự ưu tiên Boss Thế giới",
				["Mode priority order"] = "Thứ tự ưu tiên chế độ",
				["Auto open World Boss bags"] = "Tự mở túi Boss Thế giới",
				["Auto open Guild bags"] = "Tự mở túi Bang hội",
				["Auto Story"] = "Tự động Story",
				["Story strategy"] = "Chiến lược Story",
				["Story difficulty"] = "Độ khó Story",
				["Story chapter"] = "Chương Story",
				["Story stage"] = "Màn Story",
				["Game story auto mode"] = "Tự động Story mặc định game",
				["Auto Dungeon (Solo)"] = "Tự động Hầm ngục (Solo)",
				["Auto minigame Crit & Dodge"] = "Tự đánh Chí mạng & Né đòn chuẩn",
				["Dungeon combat action"] = "Kỹ năng khi vào lượt",
				["Auto pick Dungeon boons"] = "Tự chọn thẻ nâng cấp Dungeon",
				["Boon priority"] = "Ưu tiên chọn thẻ",
				["Draft fighter role"] = "Ưu tiên chọn tướng Draft",
				["Auto Boss Rush"] = "Tự động Boss Rush",
				["Auto Elem Rush"] = "Tự động Elemental Rush",
				["Use Elemental Keys"] = "Dùng Chìa khóa Nguyên tố",
				["Auto Raid (Solo)"] = "Tự động Raid (Solo)",
				["Raid difficulty"] = "Độ khó Raid",
				["Auto Arena"] = "Tự động Đấu trường",
				["Auto free summon"] = "Tự quay miễn phí hàng ngày",
				["Auto gem summon"] = "Tự quay bằng Gems",
				["Summon banner"] = "Banner triệu hồi",
				["Summon tier"] = "Bậc triệu hồi",
				["Pull amount"] = "Số lần quay",
				["Min gems reserve"] = "Giữ lại tối thiểu Gems",
				["Free Summon Now"] = "Quay miễn phí ngay",
				["Hero upgrade scope"] = "Phạm vi nâng Tướng",
				["Selected heroes"] = "Chọn Tướng cụ thể",
				["Apply scope to Awaken"] = "Áp dụng phạm vi cho Thức tỉnh",
				["Auto apply dupes (+Stars)"] = "Tự nâng Sao bằng tướng trùng",
				["Auto awaken (Evolve)"] = "Tự Thức tỉnh tướng",
				["Auto craft awaken medals"] = "Tự chế tạo Huy hiệu thức tỉnh",
				["Auto use XP scrolls"] = "Tự dùng Cuộn kinh nghiệm",
				["Allowed scroll sizes"] = "Loại cuộn cho phép",
				["Auto focus Bond XP"] = "Tự chuyển mục tiêu cày Bond",
				["Auto unlock Skill Tree"] = "Tự nâng Cây kỹ năng",
				["Auto hatch eggs"] = "Tự động ấp Trứng",
				["Egg types to hatch"] = "Loại Trứng muốn ấp",
				["Hatch amount"] = "Số lượng ấp",
				["Auto equip best pet"] = "Tự trang bị Pet mạnh nhất",
				["Auto sell extra pets"] = "Tự bán Pet thường dư thừa",
				["Auto fuse pets"] = "Tự Hợp thể (Fuse) Pet",
				["Fuse scope"] = "Phạm vi hợp thể Pet",
				["Selected pets to fuse"] = "Chọn Pet để hợp thể",
				["Fuse base priority"] = "Ưu tiên Pet giữ làm gốc",
				["Protected fodder (Never burn)"] = "Bảo vệ Pet phôi (Không nuốt)",
				["Auto roll crests"] = "Tự quay Ấn (Crest)",
				["Crest target unit"] = "Tướng quay Ấn",
				["Stop at crest rarity"] = "Dừng khi đạt Ấn phẩm chất",
				["Crest skip rarities"] = "Bỏ qua Ấn phẩm chất",
				["Sync Crest Skip Now"] = "Đồng bộ bỏ qua Ấn",
				["Auto craft gear"] = "Tự chế tạo Trang bị",
				["Gear to craft"] = "Trang bị cần chế tạo",
				["Skip craft if S/X owned"] = "Bỏ qua nếu đã có hạng S/X",
				["Min fragments reserve"] = "Giữ tối thiểu Mảnh ghép",
				["Auto salvage trash gear"] = "Tự bán / rã Trang bị rác",
				["Salvage gear rarities"] = "Phẩm chất trang bị bán/rã",
				["Keep S/X grade gear"] = "Giữ lại đồ hạng S / X",
				["Auto upgrade gear (+1 to +5)"] = "Tự cường hóa Trang bị (+1 đến +5)",
				["Upgrade gear scope"] = "Phạm vi cường hóa đồ",
				["Target upgrade level"] = "Cấp cường hóa mục tiêu",
				["Min rarity to upgrade"] = "Phẩm chất tối thiểu nâng cấp",
				["Auto reforge worn gear"] = "Tự rèn lại (Reforge) đồ mặc",
				["Stop at gear grade"] = "Dừng ở hạng trang bị",
				["Min ore reserve"] = "Giữ lại tối thiểu Quặng (Ore)",
				["Auto claim Daily"] = "Tự nhận Quà hàng ngày (Daily)",
				["Auto claim Quests"] = "Tự nhận Nhiệm vụ (Quests)",
				["Auto claim Quest Bonus"] = "Tự nhận Thưởng mốc NV (Bonus)",
				["Auto claim Achievements"] = "Tự nhận Thành tựu (Achievements)",
				["Auto claim Index"] = "Tự nhận Thưởng Bộ sưu tập (Index)",
				["Auto claim offline rewards"] = "Tự nhận thưởng treo máy",
				["Auto claim Guild quests & rewards"] = "Tự nhận NV & Thưởng Bang hội",
				["Guild claim types"] = "Loại thưởng Bang hội cần nhận",
				["Claim Group Gift"] = "Nhận quà Nhóm",
				["Claim All Rewards Now"] = "Nhận hết thưởng ngay",
				Giftcode = "Mã quà tặng (Code)",
				["Redeem Code"] = "Nhập Code",
				["Auto collect & send Tavern"] = "Tự nhận & cử đội Quán rượu",
				["Auto free weekly reroll"] = "Tự đổi nhiệm vụ miễn phí tuần",
				["Preferred reward types"] = "Ưu tiên loại phần thưởng",
				["Run Tavern Cycle Now"] = "Chạy Quán rượu ngay",
				["Auto cook & eat Ramen"] = "Tự nấu & ăn mì Ramen",
				["Preferred meal"] = "Món mì ưu tiên",
				["Auto cook extra meals"] = "Tự nấu thêm mì dự trữ",
				["Cook & Eat Now"] = "Nấu & Ăn ngay",
				["Auto buy Guild shop"] = "Tự mua Shop Bang hội",
				["Guild shop items"] = "Vật phẩm Shop Bang hội",
				["Auto buy Arena shop"] = "Tự mua Shop Đấu trường",
				["Arena shop items"] = "Vật phẩm Shop Đấu trường",
				["Auto watch Auction (Lv 50+)"] = "Tự theo dõi Đấu giá (Lv 50+)",
				["Max auction bid (Gems)"] = "Giá đấu tối đa (Gems)",
				["Anti-AFK (Input + VirtualUser)"] = "Chống AFK (Giả lập thao tác)",
				["Block game AFK rejoin"] = "Chặn game tự Rejoin khi AFK",
				["Server hop (Least players)"] = "Đổi server ít người",
				["Rejoin current server"] = "Vào lại server hiện tại",
				["Low FX mode (Game settings)"] = "Giảm hiệu ứng (Cài đặt game)",
				["Ultra AFK blackout screen"] = "Màn hình đen tiết kiệm CPU/GPU",
				["Hide summon chat lines"] = "Ẩn thông báo quay tướng ở Chat",
			}, { { "^Auto ", "Tự động " }, { "^Claim ", "Nhận " }, { "^Run ", "Chạy " } }, "Tiếng Việt")
		end

		local function fn11()
			local ok, result = pcall(function()
				local language = v.Language
				if language then
					return (v:Language())
				end
				return language
			end)

			if ok then
				return result == "vi"
			end
			return ok
		end

		fn4 = function(arg, arg2)
			if fn11() and arg2 then
				return arg2
			end
			return arg
		end

		local shared = ReplicatedStorage:WaitForChild("Shared")
		local client = ReplicatedStorage:WaitForChild("Client")
		remotes = ReplicatedStorage:WaitForChild("Remotes")

		tbl = {
			Net = (fn3(shared:WaitForChild("Net"))),
			Defs = (fn3(shared:WaitForChild("Defs"))),
			Balance = (fn3(shared:WaitForChild("Balance"))),
			Story = (fn3(shared:WaitForChild("Story"))),
			Meta = (fn3(shared:WaitForChild("Meta"))),
			Tavern = (fn3(shared:WaitForChild("Tavern"))),
			Ramen = (fn3(shared:WaitForChild("Ramen"))),
			Pets = (fn3(shared:WaitForChild("Pets"))),
			Crests = (fn3(shared:WaitForChild("Crests"))),
			Equip = (fn3(shared:WaitForChild("Equip"))),
			Dungeon = (fn3(shared:WaitForChild("Dungeon"))),
			BossRush = (fn3(shared:WaitForChild("BossRush"))),
			ElemRush = (fn3(shared:WaitForChild("ElemRush"))),
			Raid = (fn3(shared:WaitForChild("Raid"))),
			WorldBoss = (fn3(shared:WaitForChild("WorldBoss"))),
			Arena = (fn3(shared:WaitForChild("Arena"))),
			TokenShop = (fn3(shared:WaitForChild("TokenShop"))),
			Bond = (fn3(shared:WaitForChild("Bond"))),
			SkillTree = (fn3(shared:WaitForChild("SkillTree"))),
			Elements = (fn3(shared:WaitForChild("Elements"))),
			Faces = (fn3(shared:FindFirstChild("Faces"))),
			Guild = (fn3(shared:FindFirstChild("Guild"))),
			UI = (fn3(client:WaitForChild("UI"))),
			Assets = (fn3(client:FindFirstChild("Assets"))),
			Field = (fn3(client:WaitForChild("Field"))),
		}

		local storyUI = fn3(client:FindFirstChild("StoryUI"))
		tbl.StoryUI = storyUI
		tbl.DungeonUI = fn3(client:FindFirstChild("DungeonUI"))
		tbl.BossRushUI = fn3(client:FindFirstChild("BossRushUI"))
		tbl.ElemRushUI = fn3(client:FindFirstChild("ElemRushUI"))
		tbl.RaidUI = fn3(client:FindFirstChild("RaidUI"))
		tbl.ArenaUI = fn3(client:FindFirstChild("ArenaUI"))
		local secretUI = fn3(client:FindFirstChild("SecretUI"))
		tbl.SecretUI = secretUI
		tbl.WorldBossUI = fn3(client:FindFirstChild("WorldBossUI"))
		tbl.BannerUI = fn3(client:FindFirstChild("BannerUI"))

		fn5 = function(arg)
			local net = remotes:FindFirstChild(arg)

			if not net then
				net = tbl.Net
				if net then
					return (tbl.Net.Event(arg))
				end
			end

			return net
		end

		fn6 = function(arg)
			local net = remotes:FindFirstChild(arg)

			if not net then
				net = tbl.Net
				if net then
					return (tbl.Net.Func(arg))
				end
			end

			return net
		end

		fn7 = function(arg, arg2)
			local images = ReplicatedStorage:FindFirstChild("Images")

			if type(arg) == "string" and images then
				local v2 = images:FindFirstChild(arg)
				if v2 and v2:IsA("StringValue") and v2.Value ~= "" then
					return v2.Value
				end
			end

			return arg2
		end

		tbl2 = {
			gem = fn7("ui_px", "rbxassetid://124610969362884"),
			paidGem = fn7("pgem", "rbxassetid://80666012191360"),
			gemsHr = fn7("pass_drops", "rbxassetid://91884943601221"),
			wave = fn7("play_rush", "rbxassetid://114001314079750"),
			mode = fn7("play_raid", "rbxassetid://103586970039402"),
			worldBoss = fn7("eq_wb_crown", "rbxassetid://87327917438329"),
			wbDevil = fn7("wb_devil", "rbxassetid://126385502117359"),
			keys = fn7("i_ekey", "rbxassetid://94153284836829"),
			wbBag = fn7("it_wbbag", "rbxassetid://121393552720791"),
			lootBag = fn7("it_lootbag", "rbxassetid://120641420193414"),
			ramen = fn7("food_ramen", "rbxassetid://100133324581556"),
			tavern = fn7("ic_board", "rbxassetid://70660078247465"),
			speed = fn7("pass_speed", "rbxassetid://115299492202122"),
			speed3 = fn7("pass_speed3", "rbxassetid://139237383891778"),
			status = fn7("pass_speed3", "rbxassetid://139237383891778"),
		}

		tbl2.awaken = fn7("ic_awaken", "rbxassetid://83085690604602")
		tbl2.egg = fn7("egg_0", "rbxassetid://129644836854286")
		tbl2.beastEgg = fn7("begg_0", "rbxassetid://111614740652007")
		tbl2.crest = fn7("crest_token", "rbxassetid://100430152639953")
		tbl2.smith = fn7("ic_smith", "rbxassetid://121818681639966")
		tbl2.bag = fn7("ic_bag", "rbxassetid://88824552512139")
		tbl2.guild = fn7("ic_guild", "rbxassetid://76035099963068")
		tbl2.auction = fn7("ic_auction", "rbxassetid://94672806641968")
		tbl2.chest = fn7("it_gchest", "rbxassetid://110540408723632")
		local iMtoken = fn7("i_mtoken", "rbxassetid://109528088331189")
		tbl2.mtoken = iMtoken
		tbl2.vip = fn7("pass_vip", "rbxassetid://73752461798736")
		tbl2.autoskip = fn7("pass_autoskip", "rbxassetid://91469389308746")
		tbl2.cosmetic = fn7("i_cosmetic", "rbxassetid://101034294416836")
		tbl2.raidBoss = fn7("raid_gun", "rbxassetid://130896065141423")
		tbl2.breaker = fn7("eq_wb_breaker", "rbxassetid://77208723066700")
		tbl2.pendant = fn7("eq_wb_pendant", "rbxassetid://135667670013037")

		object = {
			BannerOptions = { "Standard (Featured)" },
			BannerRichOptions = {},
			BannerNameToId = { ["Standard (Featured)"] = nil },
			ChapterOptions = {},
			ChapterRichOptions = {},
			ChapterNameToIdx = {},
			MealOptions = { "Auto Best" },
			MealRichOptions = {},
			MealNameToId = {},
			GuildShopOptions = {},
			GuildShopRichOptions = {},
			GuildShopNameToId = {},
			ArenaShopOptions = {},
			ArenaShopRichOptions = {},
			ArenaShopNameToId = {},
			UnitOptions = {},
			UnitNameToKey = {},
		}

		object.CraftMeta = {}
		object.CraftNameToId = {}
		object.PetMeta = {}
		object.PetNameToKey = {}
		object.UIIconCache = {}
		object.HeroIconCache = {}

		local function uiIconMeta(arg, arg2)
			local v2 = arg
			local img = arg2
			local v3 = type

			if v3(v2) ~= "string" then
				local tbl3 = {}
				img = img or ""
				tbl3.img = img
				return tbl3
			end

			if v2 == "" then
				return { img = img or "" }
			end

			if object.UIIconCache[v2] then
				return object.UIIconCache[v2]
			end
			local img2 = fn7(v2, "")

			if img2 ~= "" then
				local tbl3 = { img = img2 }
				object.UIIconCache[v2] = tbl3
				return tbl3
			end

			local assets = tbl.Assets

			if assets and type(assets.UIIcon) == "function" then
				local v4, rectOffset, rectSize, v5 = fn2(assets.UIIcon, v2)

				if v4 and rectOffset and rectSize and type(v5) == "string" then
					local img3 = fn7(v5, "")

					if img3 ~= "" then
						local tbl3 = { img = img3, _rectOffset = rectOffset, _rectSize = rectSize }
						object.UIIconCache[v2] = tbl3
						return tbl3
					end
				end
			end

			local tbl3 = {}
			img = img or ""
			tbl3.img = img
			object.UIIconCache[v2] = tbl3
			return tbl3
		end

		object.UIIconMeta = uiIconMeta

		object.HeroIconMeta = function(arg, arg2)
			local v2 = arg
			local v3 = arg2
			local str2 = tostring(v2 or "")
			local str3

			if v3 then
				str3 = "_1"
			else
				str3 = "_0"
			end

			local str4 = str2 .. str3
			if object.HeroIconCache[str4] then
				return object.HeroIconCache[str4]
			end
			local defs = tbl.Defs
			local assets = tbl.Assets
			local img

			if not (defs) then
				img = v2
			elseif type(defs.Form) == "function" then
				local v4, v5 = fn2(defs.Form, v2, v3 == true)

				if not (v4) then
					img = v2
				elseif type(v5) == "table" then
					img = v5.img or v2
				else
					img = v2
				end
			else
				img = v2
			end

			local tbl3 = { img = fn7(img, fn7(v2, tbl2.awaken)) }
			local v4 = nil

			if assets then
				v4 = nil

				if type(assets.Sprite) == "function" then
					local v5, v6 = fn2(assets.Sprite, img)
					v4 = nil

					if v5 then
						v4 = nil

						if type(v6) == "table" then
							v4 = v6
						end
					end
				end
			end

			local faces = tbl.Faces

			if faces then
				faces = tbl.Faces[img] or tbl.Faces[v2]
			end

			if type(faces) == "table" then
				if v4 then
					local num = tonumber(faces[3])

					if not num then
						num = math.floor((v4.iw or 512) * 0.6)
					end

					local n = tonumber(faces[1]) or 0
					local n2 = tonumber(faces[2]) or 0
					local n3 = math.max(0, n)
					local n4 = math.max(0, n2)
					local min = math.min
					local iw = v4.iw or n + num
					local v5 = min(iw, n + num)
					local n5 = math.min(v4.ih or n2 + num, n2 + num)

					if n3 < v5 and n4 < n5 then
						tbl3._rectOffset = Vector2.new(n3, n4)
						tbl3._rectSize = Vector2.new(v5 - n3, n5 - n4)
					end
				end
			elseif v4 and v4.iw and v4.ih then
				local n = math.max(1, v4.iw * 0.62)
				local flag = type(v4.foot) == "table"
				local n2

				if not (flag) then
					n2 = 0.5
					tbl3._rectOffset = Vector2.new(math.clamp(n2 * v4.iw - n * 0.5, 0, math.max(0, v4.iw - n)), 0)
					tbl3._rectSize = Vector2.new(n, math.min(v4.ih, n))
					object.HeroIconCache[str4] = tbl3
					return tbl3
				end

				n2 = tonumber(v4.foot[1]) or 0.5
				tbl3._rectOffset = Vector2.new(math.clamp(n2 * v4.iw - n * 0.5, 0, math.max(0, v4.iw - n)), 0)
				tbl3._rectSize = Vector2.new(n, math.min(v4.ih, n))
			end

			object.HeroIconCache[str4] = tbl3
			return tbl3
		end

		object.MakeOpt = function(arg, arg2, arg3, col, arg4, note)
			arg3 = arg3 or {}

			local tbl3 = {
				v = arg,
				t = arg2 or tostring(arg),
				img = arg3.img or "",
				col = col,
				sub = arg4 or "",
				note = note,
				_rectOffset = arg3._rectOffset,
				_rectSize = arg3._rectSize,
			}

			tbl3._scaleType = arg3._scaleType
			return tbl3
		end

		object.ShopItemMeta = function(arg)
			if type(arg) ~= "table" then
				return { img = tbl2.auction }
			end

			if type(arg.img) == "string" and arg.img ~= "" then
				local img = fn7(arg.img, "")
				if img ~= "" then
					return { img = img }
				end
			end

			if arg.icon == "i_token" then
				return { img = tbl2.crest }
			end
			return object.UIIconMeta(arg.icon, tbl2.auction)
		end

		local defs = tbl.Defs
		table.insert(object.BannerRichOptions, object.MakeOpt("Standard (Featured)", "Standard (Featured)", { img = tbl2.autoskip }, Color3.fromRGB(110, 175, 255), "AUTO", "Follows current featured rotation"))

		if defs and defs.Banners then
			for _, banner in ipairs(defs.Banners) do
				local format = string.format
				local v2 = format("%s (%s)", tostring(banner.name or banner.id), tostring(banner.id))
				table.insert(object.BannerOptions, v2)
				object.BannerNameToId[v2] = banner.id
				local v3, tbl3

				if type(banner.featured) == "table" then
					v3 = banner.featured[1]

					if v3 then
						tbl3 = object.HeroIconMeta(v3, false) or { img = tbl2.autoskip }
					else
						v3 = nil

						if v3 then
							tbl3 = object.HeroIconMeta(v3, false) or { img = tbl2.autoskip }
						else
							tbl3 = { img = tbl2.autoskip }
						end
					end
				else
					v3 = nil

					if v3 then
						tbl3 = object.HeroIconMeta(v3, false) or { img = tbl2.autoskip }
					else
						tbl3 = { img = tbl2.autoskip }
					end
				end

				local color = Color3.fromRGB(255, 196, 46)

				if v3 then
					color = Color3.fromRGB(255, 196, 46)

					if type(defs.RarityOf) == "function" then
						local v4, v5 = fn2(defs.RarityOf, v3)
						color = Color3.fromRGB(255, 196, 46)

						if v4 then
							color = Color3.fromRGB(255, 196, 46)

							if type(v5) == "table" then
								color = Color3.fromRGB(255, 196, 46)
								color = v5.color or color
							end
						end
					end
				end

				table.insert(object.BannerRichOptions, object.MakeOpt(v2, tostring(banner.name or banner.id), tbl3, color, tostring(banner.tag or banner.id), string.format("ID: %s • Pity %s", tostring(banner.id), tostring(banner.pity or 50))))
			end
		end

		local story = tbl.Story

		if story and story.Chapters then
			for i, chapter in ipairs(story.Chapters) do
				str = string.format("%d. %s", i, tostring(chapter.name or "Chapter " .. i))
				table.insert(object.ChapterOptions, str)
				object.ChapterNameToIdx[str] = i
				local insert = table.insert
				local chapterRichOptions = object.ChapterRichOptions
				local makeOpt = object.MakeOpt
				local str2 = tostring(chapter.name or "Chapter " .. i)
				local tbl3 = { img = fn7(chapter.map, tbl2.wave) }
				insert(chapterRichOptions, makeOpt(str, str2, tbl3, chapter.color or Color3.fromRGB(110, 200, 255), "CHAPTER " .. i, "Stages " .. (i - 1) * (story.PerChapter or 5) + 1 .. "-" .. i * (story.PerChapter or 5)))
			end
		end

		local ramen = tbl.Ramen
		local insert = table.insert
		local mealRichOptions = object.MealRichOptions
		local makeOpt = object.MakeOpt
		local tbl3 = { img = tbl2.ramen }
		insert(mealRichOptions, makeOpt("Auto Best", "Auto Best", tbl3, Color3.fromRGB(95, 225, 165), "SMART", "Highest buff in bag or cookable"))

		if ramen and ramen.Meals then
			for _, meal in ipairs(ramen.Meals) do
				local v2 = tostring
				local id = meal.id
				str = string.format("%s (%s)", tostring(meal.name), v2(id))
				table.insert(object.MealOptions, str)
				object.MealNameToId[str] = meal.id
				local insert2 = table.insert
				local mealRichOptions2 = object.MealRichOptions
				local makeOpt2 = object.MakeOpt
				local str2 = tostring(meal.name)
				local ramen2 = tbl2.ramen
				local tbl4 = { img = fn7("food_" .. tostring(meal.id), ramen2) }
				insert2(mealRichOptions2, makeOpt2(str, str2, tbl4, Color3.fromRGB(255, 185, 90), "RAMEN", tostring(meal.desc or meal.id)))
			end
		end

		local tokenShop = tbl.TokenShop

		if tokenShop and tokenShop.Shops then
			if tokenShop.Shops.guild and tokenShop.Shops.guild.items then
				for _, item in ipairs(tokenShop.Shops.guild.items) do
					str = string.format("%s (%d)", tostring(item.name), tonumber(item.price) or 0)
					table.insert(object.GuildShopOptions, str)
					object.GuildShopNameToId[str] = item.id
					local insert2 = table.insert
					local guildShopRichOptions = object.GuildShopRichOptions
					local makeOpt2 = object.MakeOpt
					local str2 = tostring(item.name)
					local v2 = object.ShopItemMeta(item)
					local v3 = tostring
					local price = item.price or 0
					local str3 = v3(price) .. " TOKENS"
					local str4

					if item.max then
						str4 = "Limit: " .. tostring(item.max)
					else
						str4 = "Guild Shop"
					end

					insert2(guildShopRichOptions, makeOpt2(str, str2, v2, Color3.fromRGB(170, 145, 255), str3, str4))
				end
			end

			if tokenShop.Shops.arena and tokenShop.Shops.arena.items then
				for _, item in ipairs(tokenShop.Shops.arena.items) do
					str = string.format("%s (%d)", tostring(item.name), tonumber(item.price) or 0)
					table.insert(object.ArenaShopOptions, str)
					object.ArenaShopNameToId[str] = item.id
					local insert2 = table.insert
					local arenaShopRichOptions = object.ArenaShopRichOptions
					local makeOpt2 = object.MakeOpt
					local str2 = tostring(item.name)
					local v2 = object.ShopItemMeta(item)
					local str3 = tostring(item.price or 0) .. " TOKENS"
					local str4

					if item.max then
						str4 = "Limit: " .. tostring(item.max)
					else
						str4 = "Arena Shop"
					end

					insert2(arenaShopRichOptions, makeOpt2(str, str2, v2, Color3.fromRGB(255, 145, 110), str3, str4))
				end
			end
		end

		local equip = tbl.Equip
		local meta = tbl.Meta

		if equip and meta and equip.MapOrder and equip.ByMap then
			for i, item in ipairs(equip.MapOrder) do
				local maps = equip.Maps and equip.Maps[item]
				local v2, v3 = fn2(meta.FragName, item)

				for _, item2 in ipairs({ 1, 3, 4 }) do
					local v4 = ipairs
					local tbl4

					if equip.ByMap[item] then
						tbl4 = equip.ByMap[item][item2] or {}
					else
						tbl4 = {}
					end

					for _, id in v4(tbl4) do
						local v5, v6 = fn2(equip.Def, id)
						local v7, v8 = fn2(meta.CraftCostOf, id)

						if v5 and v6 and v7 and v8 then
							local tbl5

							if meta.GearRarities then
								tbl5 = meta.GearRarities[item2] or {}
							else
								tbl5 = {}
							end

							local v9 = tostring
							local str2 = string.format("%s [%s]", tostring(v6.name), v9(id))
							object.CraftNameToId[str2] = id
							local insert2 = table.insert
							local craftMeta = object.CraftMeta

							local tbl6 = {
								v = str2,
								id = id,
								t = tostring(v6.name),
								img = fn7(id, tbl2.smith),
								col = tbl5.color or Color3.fromRGB(176, 176, 196),
								sub = tostring(tbl5.name or "Gear"),
								mapId = item,
								mapIdx = i,
							}

							local v10 = tostring
							local name

							if maps then
								name = maps.name or item
							else
								name = item
							end

							tbl6.mapName = v10(name)
							tbl6.frags = tonumber(v8.frags) or 0
							local v11 = tostring
							local str3

							if v2 then
								str3 = v3 or "FRAGS"
							else
								str3 = "FRAGS"
							end

							tbl6.fragName = v11(str3)
							insert2(craftMeta, tbl6)
						end
					end
				end
			end
		end

		local pets = tbl.Pets

		if pets and type(pets.Defs) == "table" then
			for k, def in pairs(pets.Defs) do
				if type(def) == "table" then
					local v2, v3 = fn2(pets.Art, k, false)
					local rarityInfo = pets.RarityInfo
					local rarity = def.rarity

					if not rarity then
						rarity = 1
					end

					local v4, v5 = fn2(rarityInfo, rarity)
					local format = string.format
					local v6 = tostring
					local name = def.name or k
					local v7 = tostring
					local v8 = format("%s [%s]", v6(name), v7(k))
					object.PetNameToKey[v8] = k
					local insert2 = table.insert
					local petMeta = object.PetMeta
					local tbl4 = { v = v8, k = k, t = tostring(def.name or k) }

					if v2 then
						v3 = v3 or k
					else
						v3 = k
					end

					local beastEgg

					if def.beast then
						beastEgg = tbl2.beastEgg or tbl2.egg
					else
						beastEgg = tbl2.egg
					end

					tbl4.img = fn7(v3, beastEgg)
					local color

					if not (v4) then
						color = Color3.fromRGB(180, 180, 200)
					elseif v5 then
						color = v5.color or Color3.fromRGB(180, 180, 200)
					else
						color = Color3.fromRGB(180, 180, 200)
					end

					tbl4.col = color
					local v9 = tostring
					local name2

					if v4 and v5 then
						name2 = v5.name or "Pet"
					else
						name2 = "Pet"
					end

					local v10 = v9(name2)
					local str2

					if def.beast then
						str2 = " • BEAST"
					else
						str2 = ""
					end

					tbl4.sub = v10 .. str2
					tbl4.rarity = tonumber(def.rarity) or 1
					tbl4.beast = def.beast == true
					insert2(petMeta, tbl4)
				end
			end

			table.sort(object.PetMeta, function(a, b)
				if a.rarity == b.rarity then
					return a.t < b.t
				end
				return a.rarity > b.rarity
			end)
		end

		object.GetData = function()
			local ui = tbl.UI

			if ui then
				if type(ui.Data) ~= "function" then
					return nil
				end
				local v2, v3 = fn2(ui.Data)
				if v2 and type(v3) == "table" then
					return v3
				end
			end

			return nil
		end

		object.BuildCraftOptions = function()
			local meta2 = tbl.Meta
			local v2 = object.GetData()
			local list = {}

			for _, item in ipairs(object.CraftMeta) do
				local str2 = string.format("%d. %s • %d %s", item.mapIdx, item.mapName, item.frags, item.fragName)

				if v2 and meta2 then
					local v3, v4 = fn2(meta2.MapReached, v2, item.mapId)
					local value = select(2, fn2(meta2.Frags, v2, item.mapId))

					if not (v3) then
						str2 = string.format("%s • Locked (%d %s)", item.mapName, item.frags, item.fragName)
						table.insert(list, { v = item.v, t = item.t, img = item.img, col = item.col, sub = item.sub, note = str2 })
						continue
					end

					if v4 then
						str2 = string.format("%s • %d/%d %s", item.mapName, tonumber(value) or 0, item.frags, item.fragName)
					else
						str2 = string.format("%s • Locked (%d %s)", item.mapName, item.frags, item.fragName)
					end
				end

				table.insert(list, { v = item.v, t = item.t, img = item.img, col = item.col, sub = item.sub, note = str2 })
			end

			return list
		end

		object.BuildPetOptions = function()
			local v2 = tbl
			local pets2

			repeat
				pets2 = v2.Pets
				v2 = object
			until v2

			local v3 = v2.GetData()
			local tbl4 = {}
			local tbl5 = {}
			local tbl6 = {}

			if v3 and type(v3.petBag) == "table" then
				for _, value in pairs(v3.petBag) do
					if type(value) == "table" and value.k then
						tbl4[value.k] = (tbl4[value.k] or 0) + 1

						if value.sh ~= nil then
							tbl5[value.k] = (tbl5[value.k] or 0) + 1
						end

						if pets2 and type(pets2.Grade) == "function" then
							local v4, v5 = fn2(pets2.Grade, value.k, value.s)

							if v4 and type(v5) == "table" and v5.id == "S" then
								tbl6[value.k] = (tbl6[value.k] or 0) + 1
							end
						end
					end
				end
			end

			local list = {}

			for _, item in ipairs(object.PetMeta) do
				local n = tbl4[item.k] or 0
				local str2

				if n > 0 then
					str2 = string.format("Owned: %d • Shiny:%d • S:%d", n, tbl5[item.k] or 0, tbl6[item.k] or 0)
				else
					str2 = "Owned: 0"
				end

				table.insert(list, { v = item.v, t = item.t, img = item.img, col = item.col, sub = item.sub, note = str2 })
			end

			return list
		end

		object.BuildGearRarityOptions = function(arg)
			local meta2 = tbl.Meta
			local tbl4

			if arg then
				tbl4 = { "Common", "Rare", "Epic", "Legendary", "Mythic", "Limited", "Secret", "Divine" }
			else
				tbl4 = {}
				tbl4[1] = "Common"
				tbl4[2] = "Rare"
				tbl4[3] = "Epic"
				tbl4[4] = "Legendary"
				tbl4[5] = "Mythic"
			end

			local tbl5 = { Common = 1, Rare = 2, Epic = 3, Legendary = 4, Mythic = 5, Limited = 6, Secret = 7, Divine = 8 }
			local tbl6 = {}
			local iGear = object.UIIconMeta("i_gear", tbl2.smith)

			for _, item in ipairs(tbl4) do
				local v2 = tbl5[item]
				local gearRarities = meta2 and meta2.GearRarities and meta2.GearRarities[v2]
				local insert2 = table.insert
				local makeOpt2 = object.MakeOpt
				local color

				if gearRarities then
					color = gearRarities.color or Color3.fromRGB(180, 180, 200)
				else
					color = Color3.fromRGB(180, 180, 200)
				end

				insert2(tbl6, makeOpt2(item, item, iGear, color, "TIER " .. tostring(v2), "Rarity " .. item))
			end

			return tbl6
		end

		fn8 = function()
			local v2 = tbl

			if not v2 then
			end

			local defs2 = v2.Defs
			local v3 = object.GetData()
			local tbl4 = {}

			if v3 and type(v3.team) == "table" then
				for _, item in ipairs(v3.team) do
					tbl4[item] = true
				end
			end

			local tbl5 = {}
			local unitOptions = {}
			local tbl6 = {}
			local unitNameToKey = {}

			if v3 and type(v3.owned) == "table" and defs2 and defs2.Chars then
				for k, value in pairs(v3.owned) do
					local v4 = defs2.Chars[k]

					if v4 then
						local evo = v3.evo and v3.evo[k] == true
						local v5, v6 = fn2(defs2.Form, k, evo)
						local name

						if v5 and v6 then
							name = v6.name or v4.name or k
						else
							name = v4.name or k
						end

						local v7, v8 = fn2(defs2.LevelOf, v3, k)
						local v9, v10 = fn2(defs2.RarityOf, k)
						local rarNum = tonumber(v4.rarity) or 1
						local v11 = tostring
						local label = string.format("%s [%s]", tostring(name), v11(k))
						unitNameToKey[label] = k
						local insert2 = table.insert

						local tbl7 = {
							label = label,
							name = tostring(name),
							k = k,
							evo = evo,
							onTeam = tbl4[k] == true,
							rarNum = rarNum,
							stars = tonumber(value) or 0,
						}

						local lv

						if v7 then
							lv = tonumber(v8) or 1
						else
							lv = 1
						end

						tbl7.lv = lv
						local color

						if not (v9) then
							color = Color3.fromRGB(180, 180, 200)
						elseif v10 then
							color = v10.color or Color3.fromRGB(180, 180, 200)
						else
							color = Color3.fromRGB(180, 180, 200)
						end

						tbl7.col = color
						local v12 = tostring
						local name2

						if v9 and v10 then
							name2 = v10.name or "R" .. rarNum
						else
							name2 = "R" .. rarNum
						end

						tbl7.rarName = v12(name2)
						insert2(tbl5, tbl7)
					end
				end

				local function fn12(arg, arg2)
					if arg.onTeam ~= arg2.onTeam then
						return arg.onTeam
					end

					if arg.rarNum ~= arg2.rarNum then
						return arg.rarNum > arg2.rarNum
					end

					if arg.lv == arg2.lv then
						return arg.name < arg2.name
					end
					return arg.lv > arg2.lv
				end

				table.sort(tbl5, fn12)

				for _, item in ipairs(tbl5) do
					table.insert(unitOptions, item.label)
					local insert2 = table.insert
					local makeOpt2 = object.MakeOpt
					local label = item.label
					local name = item.name
					local v4 = object.HeroIconMeta(item.k, item.evo)
					local col = item.col
					local rarName = item.rarName
					local str2

					if item.onTeam then
						str2 = " • TEAM"
					else
						str2 = ""
					end

					insert2(tbl6, makeOpt2(label, name, v4, col, rarName .. str2, string.format("Lv.%d • +%d★", item.lv, item.stars)))
				end
			end

			local n = #unitOptions

			if n == 0 then
				local insert2 = table.insert
				insert2(unitOptions, "None")
				local insert3 = table.insert
				insert3(tbl6, object.MakeOpt("None", "None", { img = tbl2.awaken }, Color3.fromRGB(150, 150, 170), "EMPTY", "No owned heroes"))
			end

			object.UnitOptions = unitOptions
			object.UnitNameToKey = unitNameToKey
			return tbl6
		end

		fn8()

		config = {
			autoBattleSpeed = false,
			battleSpeed = "2x",
			autoUltSetting = true,
			smartTarget = false,
			targetPriority = "Boss > Lowest HP",
			autoSpecialManual = false,
			saveUltForBoss = false,
			autoGearAbility = false,
			waveResetOn = false,
			waveResetAt = 25,
			pauseInfinite = false,
			autoRevive = false,
			reviveAction = "Token -> Again",
			secretBossMode = "Ask (Default)",
			coordinatorOn = false,
			autoWorldBoss = true,
			modePriority = { "World Boss", "Elem Rush", "Boss Rush", "Raid", "Dungeon", "Story" },
			autoOpenWbBags = false,
			autoOpenGuildBags = false,
			autoStory = false,
			storyStrategy = "Push Highest",
			storyDiff = "Normal",
			storyChapter = object.ChapterOptions[1] or "1. WISTERIA SHRINE",
		}

		config.storyStage = 1
		config.storyAutoGame = "Off"
		config.autoDungeon = false
		config.dungeonAutoMini = true
		config.dungeonAction = "Smart (Ult > Skill > Attack)"
		config.dungeonAutoBoon = true
		config.dungeonBoonPreset = "Balanced (Revive > Heal > ATK > Bars)"
		config.dungeonDraftPref = "Highest Rarity"
		config.autoBossRush = false
		config.autoElemRush = false
		config.useElemKeys = false
		config.autoRaid = false
		config.raidDiff = "Normal"
		config.autoArena = false
		config.autoFreeSummon = false
		config.autoGemSummon = false
		config.summonBanner = "Standard (Featured)"
		config.summonTier = "Normal"
		config.summonAmount = "x10"
		config.minGemsReserve = 5000
		config.autoApplyDupes = false
		config.autoAwaken = false
		config.awakenUseScope = false
		config.autoCraftMedals = false
		config.autoUseScrolls = false
		config.heroUpgradeScope = "Team Only"
		config.selectedHeroes = {}
		config.scrollSizes = { "Small", "Medium", "Large" }
		config.autoFocusBond = false
		config.autoSkillTree = false
		config.autoHatchEggs = false
		config.hatchEggTypes = { "Pet Egg", "Beast Egg" }
		config.hatchCount = "x10"
		config.autoEquipBestPet = false
		config.autoSellExtraPets = false
		config.autoFusePets = false
		config.fusePetScope = "All Owned Pets"
		config.fusePetTargets = {}
		config.fuseBaseMode = "Shiny First"
		config.fuseProtect = { "Shiny", "S Grade" }
		config.autoRollCrest = false
		config.crestTargetUnit = object.UnitOptions[1] or "None"
		config.crestStopRarity = "Mythic"
		config.crestSkipRarities = { "Common" }
		config.autoCraftGear = false
		config.craftGearItems = {}
		config.craftStopOnSX = true
		config.minFragReserve = 0
		config.autoSalvageGear = false
		config.salvageGearRarities = { "Common", "Rare" }
		config.keepSXGear = true
		config.autoUpgradeGear = false
		config.upgradeGearScope = "Equipped (Team)"
		config.upgradeMaxLevel = 5
		config.upgradeMinRarity = "Epic"
		config.autoReforgeGear = false
		config.reforgeStopGrade = "S"
		config.minOreReserve = 200
		config.autoClaimDaily = false
		config.autoClaimQuests = false
		config.autoClaimQuestBonus = false
		config.autoClaimAchievements = false
		config.autoClaimIndex = false
		config.autoClaimOffline = false
		config.autoClaimGuild = false
		config.guildClaimTypes = { "Guild Quests", "Guild Milestones", "Guild Chest", "Guild Check-In", "Guild Boss Loot" }
		config.autoTavern = false
		config.tavernFreeReroll = false
		config.tavernRewardTypes = { "gems", "mats", "food" }
		config.autoRamen = false
		config.ramenMeal = "Auto Best"
		config.autoCookExtra = false
		config.autoGuildShop = false
		config.guildShopItems = {}
		config.autoArenaShop = false
		config.arenaShopItems = {}
		config.autoAuctionWatch = false
		config.maxAuctionBid = 10000
		config.antiAfk = true
		config.blockAfkRejoin = true
		config.lowFxMode = false
		config.blackoutMode = false
		config.hideChatPulls = false
		state = { alive = true, startedAt = os.clock(), startGems = nil, frames = 0, conns = {}, cleanup = {} }
	end

	state.statusText = "Idle"
	state.activeMode = "Infinite"
	state.lastSynced = {}
	state.wbDeadEpoch = nil
	state.wbEnteredEpoch = nil
	state.dungeonLockedUntil = 0
	state.arenaClosedUntil = 0
	state.elemNoTeamUntil = 0
	state.raidFailedUntil = 0
	state.storyLockedUntil = 0
	state.auctionLockedUntil = 0
	state.lastTargets = {}
	state.lastSpecialAt = 0
	state.lastGearAt = 0
	state.lastDungeonActKey = ""
	state.lastDungeonActAt = 0
	state.lastBoonAt = 0
	state.lastDraftPickAt = 0
	state.lastPassiveRun = 0
	state.lastGuildViewAt = 0
	state.cachedGuildView = nil
	state.lastModeSwitchAt = 0
	state.lastAntiAfkInput = 0
	state.lastAuctionNotify = {}
	state.blackoutGui = nil
	state.blackoutLbl = nil
	state.hookApplied = false
	local flags, tbl3, fn9, fn10, fn11, fn12, fn13, fn14, fn15, fn16
	local fn17, fn18, hop, vxezeHubWindow, fn19, fn20, fn21, Modes

	do
		state.oldNamecall = nil
		state.uiQueue = {}
		flags = {}
		tbl3 = {}

		fn9 = function(key, arg)
			flags[key] = arg
			return arg
		end

		fn10 = function(arg, arg2)
			local connection = arg:Connect(arg2)
			table.insert(state.conns, connection)
			return connection
		end

		fn11 = function(key, arg)
			state.uiQueue[key] = arg
		end

		fn12 = function(arg, arg2, arg3, arg4)
			fn11("nt_" .. tostring(arg) .. "_" .. tostring(arg2), function()
				if v and v.Notify then
					v:Notify(arg, arg2, arg3 or "info", arg4 or 4)
				end
			end)
		end

		fn13 = function()
			local ui = tbl.UI

			if ui then
				if type(ui.Data) ~= "function" then
					return nil
				end
				local v2, v3 = fn2(ui.Data)
				if v2 and type(v3) == "table" then
					return v3
				end
			end

			return nil
		end

		fn14 = function(arg)
			local num = tonumber(arg)

			if not (num) then
				num = 0
			elseif num >= 1e9 then
				return string.format("%.2fB", num / 1e9)
			end

			if num >= 1000000 then
				return string.format("%.2fM", num / 1000000)
			end

			if num >= 1000 then
				return string.format("%.1fK", num / 1000)
			end
			return tostring(math.floor(num))
		end

		fn15 = function(arg)
			local n = math.max(0, math.floor(tonumber(arg) or 0))
			local n2 = n // 3600
			local n3 = n // 60 % 60
			local n4 = n % 60
			if n2 > 0 then
				return string.format("%d:%02d:%02d", n2, n3, n4)
			end
			return string.format("%02d:%02d", n3, n4)
		end

		fn16 = function()
			local defs = tbl.Defs

			if defs and type(defs.ServerNow) == "function" then
				local v2, v3 = fn2(defs.ServerNow)
				if v2 and type(v3) == "number" then
					return v3
				end
			end

			return os.time()
		end

		fn17 = function()
			local tavern = tbl.Tavern

			if tavern and type(tavern.Now) == "function" then
				local v2, v3 = fn2(tavern.Now)
				if v2 and type(v3) == "number" then
					return v3
				end
			end

			return math.floor(fn16())
		end

		fn18 = function()
			if tbl.WorldBossUI and type(tbl.WorldBossUI.InFight) == "function" then
				local v2, v3 = fn2(tbl.WorldBossUI.InFight)
				if v2 and v3 then
					return "World Boss"
				end
			end

			local secretUI = tbl.SecretUI

			if secretUI and type(tbl.SecretUI.InFight) == "function" then
				local v2, v3 = fn2(tbl.SecretUI.InFight)
				if v2 and v3 then
					return "Secret Boss"
				end
			end

			if tbl.DungeonUI and type(tbl.DungeonUI.InFight) == "function" then
				local v2, v3 = fn2(tbl.DungeonUI.InFight)
				if v2 and v3 then
					return "Dungeon"
				end
			end

			if tbl.ElemRushUI and type(tbl.ElemRushUI.InFight) == "function" then
				local v2, v3 = fn2(tbl.ElemRushUI.InFight)
				if v2 and v3 then
					return "Elem Rush"
				end
			end

			if tbl.BossRushUI and type(tbl.BossRushUI.InRush) == "function" then
				local v2, v3 = fn2(tbl.BossRushUI.InRush)
				if v2 and v3 then
					return "Boss Rush"
				end
			end

			if tbl.RaidUI and type(tbl.RaidUI.InRaid) == "function" then
				local v2, v3 = fn2(tbl.RaidUI.InRaid)
				if v2 and v3 then
					return "Raid"
				end
			end

			if tbl.ArenaUI and type(tbl.ArenaUI.InArena) == "function" then
				local v2, v3 = fn2(tbl.ArenaUI.InArena)
				if v2 and v3 then
					return "Arena"
				end
			end

			if tbl.StoryUI and type(tbl.StoryUI.InStory) == "function" then
				local v2, v3 = fn2(tbl.StoryUI.InStory)
				if v2 and v3 then
					return "Story"
				end
			end

			return "Infinite"
		end

		hop = function()
			task.spawn(function()
				local ok, result = pcall(game.HttpGet, game, string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100", game.PlaceId))
				local v2 = pcall
				local jsonDecode = HttpService.JSONDecode

				if not (ok and result) then
					result = ""
				end

				local v3, v4 = v2(jsonDecode, HttpService, result)
				local v5 = ipairs
				local data

				if v3 and type(v4) == "table" then
					data = v4.data
					data = data or {}
				else
					data = {}
				end

				local v6 = nil

				for _, value in v5(data) do
					if value.id == game.JobId then
						continue
					end
					local playing = value.playing or 0
					local maxPlayers = value.maxPlayers

					if maxPlayers then
						if not (playing < maxPlayers) then
							continue
						end
					elseif not (playing < 12) then
						continue
					end

					if v6 then
						local playing2 = value.playing or 999
						local playing3 = v6.playing

						if playing3 then
							if not (playing2 < playing3) then
								continue
							end
						elseif not (playing2 < 999) then
							continue
						end
					end

					v6 = value
				end

				local v7 = v
				local notify = v.Notify
				local serverHop = fn4("Server Hop", "Đổi máy chủ")
				local v8

				if v6 then
					local format = string.format
					local playing = v6.playing
					v8 = fn4(string.format("Joining server with %d players...", v6.playing), format("Đang vào server có %d người...", playing)) or fn4("Joining a random server...", "Đang vào server ngẫu nhiên...")
				else
					v8 = fn4("Joining a random server...", "Đang vào server ngẫu nhiên...")
				end

				notify(v7, serverHop, v8, "info")
				if v6 then
					TeleportService:TeleportToPlaceInstance(game.PlaceId, v6.id, localPlayer)
					return
				end
				TeleportService:Teleport(game.PlaceId, localPlayer)
			end)
		end

		str = function(arg)
			local v2 = arg
			local playerGui = localPlayer and localPlayer:FindFirstChild("PlayerGui")

			if playerGui then
				local rollBrawl = playerGui:FindFirstChild("RollBrawl")

				if rollBrawl then
					local stage = rollBrawl:FindFirstChild("Stage")
					local cutLayer = rollBrawl:FindFirstChild("CutLayer")

					if stage and stage:IsA("GuiObject") then
						stage.Visible = not v2
					end

					if cutLayer and cutLayer:IsA("GuiObject") then
						cutLayer.Visible = not v2
					end
				end
			end

			local function fn22()
				if RunService.Set3dRenderingEnabled then
					RunService:Set3dRenderingEnabled(not v2)
				end
			end

			pcall(fn22)

			if v2 then
				if not state.blackoutGui then
					local hui

					if gethui then
						hui = gethui() or CoreGui
					else
						hui = CoreGui
					end

					local screenGui = Instance.new("ScreenGui")
					screenGui.Name = "VxezeAPLBlackout"
					screenGui.DisplayOrder = 5
					screenGui.IgnoreGuiInset = true
					screenGui.ResetOnSpawn = false
					screenGui.Parent = hui
					local frame = Instance.new("Frame")
					frame.Size = UDim2.new(1, 0, 1, 0)
					frame.BackgroundColor3 = Color3.fromRGB(10, 11, 16)
					frame.BorderSizePixel = 0
					frame.Parent = screenGui
					local textLabel = Instance.new("TextLabel")
					textLabel.AnchorPoint = Vector2.new(0.5, 0.5)
					textLabel.Position = UDim2.new(0.5, 0, 0.47999998927116394, 0)
					textLabel.Size = UDim2.new(0, 620, 0, 180)
					textLabel.BackgroundTransparency = 1
					textLabel.Font = Enum.Font.GothamBold
					textLabel.TextSize = 18
					textLabel.TextColor3 = Color3.fromRGB(220, 232, 255)
					textLabel.Text = "VXEZE HUB ULTRA AFK"
					textLabel.Parent = frame
					local textButton = Instance.new("TextButton")
					textButton.AnchorPoint = Vector2.new(0.5, 0)
					textButton.Position = UDim2.new(0.5, 0, 0.64999997615814209, 0)
					textButton.Size = UDim2.new(0, 220, 0, 42)
					textButton.BackgroundColor3 = Color3.fromRGB(40, 48, 72)
					textButton.TextColor3 = Color3.new(1, 1, 1)
					textButton.Font = Enum.Font.GothamBold
					textButton.TextSize = 14
					textButton.Text = fn4("Disable Blackout", "Tắt màn hình đen")
					textButton.Parent = frame
					local uiCorner = Instance.new("UICorner")
					uiCorner.CornerRadius = UDim.new(0, 10)
					uiCorner.Parent = textButton

					local function fn23()
						if flags.blackoutMode then
							flags.blackoutMode:Set(false)
							return
						end
						config.blackoutMode = false
						str(false)
					end

					textButton.Activated:Connect(fn23)
					state.blackoutGui = screenGui
					state.blackoutLbl = textLabel
				end

				state.blackoutGui.Enabled = true
				return
			elseif state.blackoutGui then
				state.blackoutGui.Enabled = false
			end
		end

		vxezeHubWindow = v:Window({
			Id = "VxezeAPL",
			Title = "Vxeze Hub",
			Game = "Anime Pixel Legends",
			Version = "v1.0.0",
			Key = Enum.KeyCode.LeftControl,
		})

		tbl3.Window = vxezeHubWindow
		local pick = vxezeHubWindow.Pick

		if type(pick) == "function" then
			vxezeHubWindow.Pick = function(arg, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
				pick(arg, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
				if type(arg3) ~= "table" then
					return
				end

				if type(arg3[1]) ~= "table" then
					return
				end
				local pickerScroll = tbl3.PickerScroll
				local parent, flag

				if pickerScroll then
					if not pickerScroll.Parent and vxezeHubWindow.Gui then
						for _, descendant in ipairs(vxezeHubWindow.Gui:GetDescendants()) do
							if descendant:IsA("ScrollingFrame") and descendant:FindFirstChildOfClass("UIGridLayout") then
								parent = descendant.Parent

								if parent then
									flag = false

									for _, descendant2 in ipairs(parent:GetDescendants()) do
										if descendant2:IsA("TextBox") and descendant2.PlaceholderText == "Filter" then
											flag = true
											break
										end
									end

									if flag then
										tbl3.PickerScroll = descendant
										pickerScroll = descendant
										break
									end
								end
							end
						end
					end
				elseif vxezeHubWindow.Gui then
					for _, descendant in ipairs(vxezeHubWindow.Gui:GetDescendants()) do
						if descendant:IsA("ScrollingFrame") and descendant:FindFirstChildOfClass("UIGridLayout") then
							parent = descendant.Parent

							if parent then
								flag = false

								for _, descendant2 in ipairs(parent:GetDescendants()) do
									if descendant2:IsA("TextBox") and descendant2.PlaceholderText == "Filter" then
										flag = true
										break
									end
								end

								if flag then
									tbl3.PickerScroll = descendant
									pickerScroll = descendant
									break
								end
							end
						end
					end
				end

				if pickerScroll then
					for _, child in ipairs(pickerScroll:GetChildren()) do
						if child:IsA("Frame") then
							local v2 = arg3[child.LayoutOrder]

							if type(v2) == "table" then
								local textButton = child:FindFirstChildOfClass("TextButton")

								if textButton then
									for _, child2 in ipairs(textButton:GetChildren()) do
										if child2:IsA("Frame") then
											local imageLabel = child2:FindFirstChildOfClass("ImageLabel")

											if imageLabel then
												imageLabel.ResampleMode = Enum.ResamplerMode.Pixelated
												imageLabel.ImageColor3 = v2._tint or Color3.new(1, 1, 1)
												imageLabel.ImageRectOffset = v2._rectOffset or Vector2.zero
												imageLabel.ImageRectSize = v2._rectSize or Vector2.zero
												imageLabel.ScaleType = v2._scaleType or Enum.ScaleType.Fit
												break
											end
										end
									end
								end
							end
						end
					end
				end
			end
		end

		fn19 = function(arg, arg2, arg3, arg4)
			local section = arg:Section(arg2, arg3, arg4)

			if type(arg3) == "string" and arg3:sub(1, 13) == "rbxassetid://" and section and section.hd then
				local imageLabel = section.hd:FindFirstChildWhichIsA("ImageLabel")

				if imageLabel then
					imageLabel.ImageColor3 = Color3.new(1, 1, 1)
					imageLabel.ScaleType = Enum.ScaleType.Fit
					imageLabel.ResampleMode = Enum.ResamplerMode.Pixelated
					return section
				end
			end

			return section
		end

		local home = vxezeHubWindow.Home

		local tbl4 = {
			Game = "Anime Pixel Legends",
			Key = "Vxeze Hub APL",
			Discord = "https://discord.com/invite/c4SPpKtKJ8",
			Community = "Vxeze Hub Discord",
			Hop = hop,
			Unload = function()
				local dialog = vxezeHubWindow.Dialog
				local v2 = vxezeHubWindow

				local tbl4 = {
					Title = fn4("Unload Vxeze Hub", "Đóng Vxeze Hub"),
					Kind = "warn",
					Text = fn4("Every automation stops and the menu closes. You stay in this server.", "Mọi tự động hóa sẽ dừng và menu đóng lại. Bạn vẫn ở lại server này."),
				}

				local buttons = {}
				local tbl5 = { fn4("Cancel", "Hủy") }

				local tbl6 = {
					fn4("Unload", "Đóng Hub"),
					function()
						task.defer(function()
							if genv.VxezeAPL and genv.VxezeAPL.Destroy then
								genv.VxezeAPL.Destroy()
							end
						end)
					end,
					true,
				}

				buttons[1] = tbl5
				buttons[2] = tbl6
				tbl4.Buttons = buttons
				dialog(v2, tbl4)
			end,
		}

		local news = {}
		local tbl5 = { "NEW", "v1.0.0 Full VxezePortV2 Hub for Anime Pixel Legends (EN/VI)", "Vxeze Hub", os.time() }

		local tbl6 = {
			"NEW",
			"Mode Coordinator: World Boss > Rush > Raid > Dungeon > Story",
			"Vxeze Hub",
			os.time(),
		}

		local tbl7 = {
			"NEW",
			"Dungeon Perfect Crit/Dodge Solver + Smart Tavern Party Optimizer",
			"Vxeze Hub",
			os.time(),
		}

		local tbl8 = {
			"IMP",
			"Dual Anti-AFK (Blocks 18m auto-rejoin + 20m idle kick) & Ultra Blackout",
			"Vxeze Hub",
			os.time(),
		}

		news[1] = tbl5
		news[2] = tbl6
		news[3] = tbl7
		news[4] = tbl8
		tbl4.News = news

		tbl3.Session = home(vxezeHubWindow, tbl4):Stats("Session", {
			{ "Gems", tbl2.gem },
			{ "Gems / hr", tbl2.gemsHr },
			{ "Wave / Best", tbl2.wave },
			{ "Active Mode", tbl2.mode },
			{ "World Boss", tbl2.worldBoss },
			{ "Keys & Bags", tbl2.keys },
			{ "Ramen Buff", tbl2.ramen },
			{ "Tavern", tbl2.tavern },
			{ "Session time", tbl2.speed },
		})

		local v2 = pcall
		local globalChat = vxezeHubWindow.GlobalChat

		local tbl9 = {
			Name = "Global Chat",
			Title = "Global Chat",
			Endpoint = "https://vxezestudio.online/api/global-chat",
		}

		tbl9.ApiKey = "olwenth05dzkhoaito"
		tbl9.GameName = "Anime Pixel Legends"
		tbl9.MaxMessages = 50
		tbl9.HistoryLimit = 50
		tbl9.PollInterval = 3
		tbl9.Placeholder = "Message everyone using this script..."

		tbl9.RoleTags = {
			["11464210153"] = { Label = "ADMIN", Color = "#EF4444" },
			["10611068537"] = { Label = "SUPPORT", Color = "#3B82F6" },
			["8274772008"] = { Label = "SUPPORT", Color = "#3B82F6" },
		}

		tbl9.OnSound = function(arg)
			if type(arg) ~= "table" or arg.Kind ~= "ban" then
				return
			end
			v:Notify("Global Chat", (arg.PlayerName or "A player") .. " was banned from Global Chat", "warn")
		end

		v2(globalChat, vxezeHubWindow, tbl9)

		fn20 = function(arg, arg2)
			local Setting = fn5("Setting")

			if Setting then
				Setting:FireServer(arg, arg2)
			end
		end

		fn21 = function(arg, arg2)
			local Setting = fn5("Setting")

			if Setting then
				Setting:FireServer("opt", { arg, arg2 })
			end
		end

		local tab = vxezeHubWindow:Tab("Combat", "swords")
		local v3 = tab:Sub("Battle & Farm")
		Modes = tab:Sub("Modes")
		local liveStatus = fn19(v3, "Live Status", tbl2.status, 1)

		tbl3.CombatStats = liveStatus:Stats({
			{ "Mode", tbl2.mode },
			{ "Wave / Best", tbl2.wave },
			{ "Target", tbl2.breaker },
			{ "World Boss", tbl2.wbDevil },
		})

		tbl3.CombatStatus = liveStatus:Text("Initializing...")
		local combatAutomation = fn19(v3, "Combat Automation", tbl2.breaker, 1)

		fn9("autoBattleSpeed", combatAutomation:Toggle("Auto battle speed", config.autoBattleSpeed, function(autoBattleSpeed)
			config.autoBattleSpeed = autoBattleSpeed
			state.lastSynced.speed = nil
		end))

		fn9("battleSpeed", combatAutomation:Dropdown("Battle speed", { "1x", "2x", "3x" }, config.battleSpeed, function(battleSpeed)
			config.battleSpeed = battleSpeed
			state.lastSynced.speed = nil
		end))

		fn9("autoUltSetting", combatAutomation:Toggle("Auto ultimate (Game setting)", config.autoUltSetting, function(autoUltSetting)
			config.autoUltSetting = autoUltSetting
			local v4 = fn13()

			if v4 then
				v4.auto = autoUltSetting
			end

			fn20("auto", autoUltSetting)
		end))

		fn9("smartTarget", combatAutomation:Toggle("Smart focus target", config.smartTarget, function(smartTarget)
			config.smartTarget = smartTarget
		end))

		fn9("targetPriority", combatAutomation:Dropdown("Target priority", { "Boss > Lowest HP", "Boss > Highest HP", "Lowest HP", "Highest HP" }, config.targetPriority, function(targetPriority)
			config.targetPriority = targetPriority
		end))

		fn9("autoSpecialManual", combatAutomation:Toggle("Auto special (Manual mode)", config.autoSpecialManual, function(autoSpecialManual)
			config.autoSpecialManual = autoSpecialManual
		end))

		fn9("saveUltForBoss", combatAutomation:Toggle("Save ultimate for boss", config.saveUltForBoss, function(saveUltForBoss)
			config.saveUltForBoss = saveUltForBoss
		end))

		fn9("autoGearAbility", combatAutomation:Toggle("Auto gear ability", config.autoGearAbility, function(autoGearAbility)
			config.autoGearAbility = autoGearAbility
		end))

		local v4 = fn19(v3, "Infinite & Recovery", tbl2.speed3, 2)

		fn9("waveResetOn", v4:Toggle("Infinite wave reset", config.waveResetOn, function(waveResetOn)
			config.waveResetOn = waveResetOn
			local waveResetAt

			if waveResetOn then
				waveResetAt = config.waveResetAt or 0
			else
				waveResetAt = 0
			end

			local v5 = fn13()

			if v5 and v5.opts then
				v5.opts.waveReset = waveResetAt
			end

			fn21("waveReset", waveResetAt)
		end))

		fn9("waveResetAt", v4:Slider("Reset after wave", 5, 500, config.waveResetAt, function(waveResetAt)
			config.waveResetAt = waveResetAt

			if config.waveResetOn then
				local v5 = fn13()

				if v5 and v5.opts then
					v5.opts.waveReset = waveResetAt
				end

				fn21("waveReset", waveResetAt)
			end
		end, "", 1))

		fn9("pauseInfinite", v4:Toggle("Pause infinite farm", config.pauseInfinite, function(pauseInfinite)
			config.pauseInfinite = pauseInfinite
			fn20("hold", pauseInfinite)
		end))

		v4:Button("Apply Pause/Resume Now", "Apply", function()
			fn20("hold", config.pauseInfinite)
			local pausedInfinite

			if config.pauseInfinite then
				pausedInfinite = fn4("Paused Infinite", "Đã tạm dừng Vô tận") or fn4("Resumed Infinite", "Đã tiếp tục Vô tận")
			else
				pausedInfinite = fn4("Resumed Infinite", "Đã tiếp tục Vô tận")
			end

			fn12("Infinite", pausedInfinite, "info", 2.5)
		end)

		fn9("autoRevive", v4:Toggle("Auto revive / retry", config.autoRevive, function(autoRevive)
			config.autoRevive = autoRevive
		end))

		fn9("reviveAction", v4:Dropdown("Revive action", { "Token -> Again", "Again Only", "Give Up" }, config.reviveAction, function(reviveAction)
			config.reviveAction = reviveAction
		end))

		fn9("secretBossMode", v4:Dropdown("Secret boss action", { "Ask (Default)", "Auto Fight", "Ignore" }, config.secretBossMode, function(arg)
			local secretBossMode = arg
			config.secretBossMode = secretBossMode
			local v5 = fn13()

			if secretBossMode ~= "Auto Fight" then
				if secretBossMode == "Ignore" then
					if v5 and v5.opts then
						v5.opts.sbAuto = false
						v5.opts.sbIgnore = true
					end

					fn21("sbAuto", false)
					fn21("sbIgnore", true)
				else
					if v5 and v5.opts then
						v5.opts.sbAuto = false
						v5.opts.sbIgnore = false
					end

					fn21("sbAuto", false)
					fn21("sbIgnore", false)
				end

				return
			end

			if v5 and v5.opts then
				v5.opts.sbAuto = true
				v5.opts.sbIgnore = false
			end

			fn21("sbAuto", true)
			fn21("sbIgnore", false)
		end))

		v3:Arrange({ { "Live Status", "Combat Automation" }, { "Infinite & Recovery" } })
		local modeCoordinator = fn19(Modes, "Mode Coordinator", tbl2.worldBoss, 1)

		local function fn22(coordinatorOn)
			config.coordinatorOn = coordinatorOn
		end

		fn9("coordinatorOn", modeCoordinator:Toggle("Enable mode coordinator", config.coordinatorOn, fn22, "Schedules enabled modes without conflicts"))

		fn9("autoWorldBoss", modeCoordinator:Toggle("Auto World Boss interrupt", config.autoWorldBoss, function(autoWorldBoss)
			config.autoWorldBoss = autoWorldBoss
		end))

		fn9("modePriority", modeCoordinator:Order("Mode priority order", config.modePriority, function(modePriority)
			config.modePriority = modePriority
		end))

		fn9("autoOpenWbBags", modeCoordinator:Toggle("Auto open World Boss bags", config.autoOpenWbBags, function(autoOpenWbBags)
			config.autoOpenWbBags = autoOpenWbBags
		end))

		local function fn23(autoOpenGuildBags)
			config.autoOpenGuildBags = autoOpenGuildBags
		end

		fn9("autoOpenGuildBags", modeCoordinator:Toggle("Auto open Guild bags", config.autoOpenGuildBags, fn23))
		local storyMode = fn19(Modes, "Story Mode", tbl2.wave, 1)

		fn9("autoStory", storyMode:Toggle("Auto Story", config.autoStory, function(autoStory)
			config.autoStory = autoStory
		end))

		fn9("storyStrategy", storyMode:Dropdown("Story strategy", { "Push Highest", "Repeat Stage" }, config.storyStrategy, function(storyStrategy)
			config.storyStrategy = storyStrategy
		end))

		local dropdown = storyMode.Dropdown
		local tbl10 = {}
		tbl10[1] = "Normal"
		tbl10[2] = "Hard"
		tbl10[3] = "Nightmare"
		tbl10[4] = "Abyss"

		local function fn24(storyDiff)
			config.storyDiff = storyDiff
		end

		fn9("storyDiff", dropdown(storyMode, "Story difficulty", tbl10, config.storyDiff, fn24))

		fn9("storyChapter", storyMode:Dropdown("Story chapter", object.ChapterRichOptions, config.storyChapter, function(storyChapter)
			config.storyChapter = storyChapter
		end))

		fn9("storyStage", storyMode:Slider("Story stage", 1, 5, config.storyStage, function(storyStage)
			config.storyStage = storyStage
		end, "", 1))

		fn9("storyAutoGame", storyMode:Dropdown("Game story auto mode", { "Off", "Next", "Repeat" }, config.storyAutoGame, function(storyAutoGame)
			config.storyAutoGame = storyAutoGame
			local storyAuto

			if storyAutoGame == "Repeat" then
				storyAuto = "repeat"
			else
				storyAuto = storyAutoGame == "Next"
			end

			local v5 = fn13()

			if v5 then
				v5.storyAuto = storyAuto
			end

			fn20("storyAuto", storyAuto)
		end))

		local dungeonSolver = fn19(Modes, "Dungeon Solver", tbl2.keys, 2)

		fn9("autoDungeon", dungeonSolver:Toggle("Auto Dungeon (Solo)", config.autoDungeon, function(autoDungeon)
			config.autoDungeon = autoDungeon
			state.dungeonLockedUntil = 0
		end))

		fn9("dungeonAutoMini", dungeonSolver:Toggle("Auto minigame Crit & Dodge", config.dungeonAutoMini, function(dungeonAutoMini)
			config.dungeonAutoMini = dungeonAutoMini
		end, "Hits exact green zone on turns and dodges"))

		local function fn25(dungeonAction)
			config.dungeonAction = dungeonAction
		end

		fn9("dungeonAction", dungeonSolver:Dropdown("Dungeon combat action", { "Smart (Ult > Skill > Attack)", "Skill > Attack", "Attack Only" }, config.dungeonAction, fn25))

		fn9("dungeonAutoBoon", dungeonSolver:Toggle("Auto pick Dungeon boons", config.dungeonAutoBoon, function(dungeonAutoBoon)
			config.dungeonAutoBoon = dungeonAutoBoon
		end))

		fn9("dungeonBoonPreset", dungeonSolver:Dropdown("Boon priority", {
			"Balanced (Revive > Heal > ATK > Bars)",
			"Full Damage (ATK > Surge > Bars)",
			"Survival (Revive > Heal > HP)",
		}, config.dungeonBoonPreset, function(dungeonBoonPreset)
			config.dungeonBoonPreset = dungeonBoonPreset
		end))

		fn9("dungeonDraftPref", dungeonSolver:Dropdown("Draft fighter role", { "Highest Rarity", "DPS First", "Healer First" }, config.dungeonDraftPref, function(dungeonDraftPref)
			config.dungeonDraftPref = dungeonDraftPref
		end))
	end

	do
		local v2 = fn19(Modes, "Rush, Raid & Arena", tbl2.raidBoss, 2)

		fn9("autoBossRush", v2:Toggle("Auto Boss Rush", config.autoBossRush, function(autoBossRush)
			config.autoBossRush = autoBossRush

			if autoBossRush then
				fn21("rushAuto", true)
			end
		end))

		fn9("autoElemRush", v2:Toggle("Auto Elem Rush", config.autoElemRush, function(autoElemRush)
			config.autoElemRush = autoElemRush
			state.elemNoTeamUntil = 0
		end))

		fn9("useElemKeys", v2:Toggle("Use Elemental Keys", config.useElemKeys, function(useElemKeys)
			config.useElemKeys = useElemKeys
		end))

		local toggle = v2.Toggle
		local autoRaid = config.autoRaid

		local function fn22(autoRaid2)
			config.autoRaid = autoRaid2
			state.raidFailedUntil = 0

			if autoRaid2 then
				fn20("raidAuto", true)
			end
		end

		fn9("autoRaid", toggle(v2, "Auto Raid (Solo)", autoRaid, fn22))

		fn9("raidDiff", v2:Dropdown("Raid difficulty", { "Normal", "Nightmare", "Abyss" }, config.raidDiff, function(raidDiff)
			config.raidDiff = raidDiff
		end))

		fn9("autoArena", v2:Toggle("Auto Arena", config.autoArena, function(autoArena)
			config.autoArena = autoArena
			state.arenaClosedUntil = 0
		end))
	end

	Modes:Arrange({ { "Mode Coordinator", "Story Mode" }, { "Dungeon Solver", "Rush, Raid & Arena" } })
	local v2, v3
	local tab = vxezeHubWindow:Tab("Units & Gacha", "star")
	v2 = tab:Sub("Summon & Upgrades")
	v3 = tab:Sub("Crests, Pets & Gear")

	do
		local autoSummon = fn19(v2, "Auto Summon", tbl2.autoskip, 1)

		fn9("autoFreeSummon", autoSummon:Toggle("Auto free summon", config.autoFreeSummon, function(autoFreeSummon)
			config.autoFreeSummon = autoFreeSummon
		end))

		local function fn22(autoGemSummon)
			config.autoGemSummon = autoGemSummon
		end

		fn9("autoGemSummon", autoSummon:Toggle("Auto gem summon", config.autoGemSummon, fn22))

		fn9("summonBanner", autoSummon:Dropdown("Summon banner", object.BannerRichOptions, config.summonBanner, function(summonBanner)
			config.summonBanner = summonBanner
		end))

		local dropdown = autoSummon.Dropdown
		local tbl4 = {}
		local Normal = object.MakeOpt("Normal", "Normal", object.UIIconMeta("i_star", tbl2.autoskip), Color3.fromRGB(160, 175, 200), "BASE", "Standard rates")
		local Gold = object.MakeOpt("Gold", "Gold", { img = fn7("star_gold", tbl2.vip) }, Color3.fromRGB(255, 205, 65), "GOLD", "Higher rarity boost")
		local makeOpt = object.MakeOpt
		local iGem = object.UIIconMeta("i_gem", tbl2.gem)
		tbl4[1] = Normal
		tbl4[2] = Gold

		do
			local values = table.pack(makeOpt("Diamond", "Diamond", iGem, Color3.fromRGB(95, 225, 255), "DIAMOND", "Highest rarity boost"))
			table.move(values, 1, values.n, 3, tbl4)
		end

		fn9("summonTier", dropdown(autoSummon, "Summon tier", tbl4, config.summonTier, function(summonTier)
			config.summonTier = summonTier
		end))

		local dropdown2 = autoSummon.Dropdown
		local tbl5 = {}
		local x1 = object.MakeOpt("x1", "x1 Pull", { img = tbl2.autoskip }, Color3.fromRGB(160, 175, 200), "SINGLE", "1 pull per batch")
		local x10 = object.MakeOpt("x10", "x10 Pull", { img = tbl2.autoskip }, Color3.fromRGB(100, 195, 255), "MULTI", "10 pulls per batch")
		local makeOpt2 = object.MakeOpt
		local tbl6 = { img = tbl2.vip }
		tbl5[1] = x1
		tbl5[2] = x10

		do
			local values = table.pack(makeOpt2("x50", "x50 Pull", tbl6, Color3.fromRGB(255, 195, 70), "MEGA", "50 pulls per batch"))
			table.move(values, 1, values.n, 3, tbl5)
		end

		fn9("summonAmount", dropdown2(autoSummon, "Pull amount", tbl5, config.summonAmount, function(summonAmount)
			config.summonAmount = summonAmount
		end))

		local function fn23(minGemsReserve)
			config.minGemsReserve = minGemsReserve
		end

		fn9("minGemsReserve", autoSummon:Slider("Min gems reserve", 0, 50000, config.minGemsReserve, fn23, " Gems", 500))

		autoSummon:Button("Free Summon Now", "Roll", function()
			task.spawn(function()
				local Roll = fn6("Roll")

				if Roll then
					local ok, result = pcall(Roll.InvokeServer, Roll, 10, nil, "free", nil, nil)
					if ok and type(result) == "table" and result.ok then
						fn12("Summon", fn4("Free summon completed!", "Quay miễn phí thành công!"), "ok")
						return
					end
					local v4 = tostring
					local msg

					if type(result) == "table" then
						msg = result.msg

						if not msg then
							msg = "Not ready"
							fn12("Summon", v4(msg), "warn")
							return
						end
					else
						msg = "Not ready"
					end

					fn12("Summon", v4(msg), "warn")
				end
			end)
		end)
	end

	do
		local unitProgression = fn19(v2, "Unit Progression", tbl2.awaken, 2)
		local dropdown = unitProgression.Dropdown
		local tbl4 = {}
		local v4 = object.MakeOpt("Team Only", "Team Only", object.UIIconMeta("h_sword", tbl2.mode), Color3.fromRGB(95, 200, 255), "TEAM", "Active squad heroes")
		local v5 = object.MakeOpt("All Owned", "All Owned", object.UIIconMeta("i_star", tbl2.awaken), Color3.fromRGB(255, 200, 75), "ALL", "Every hero owned")
		local makeOpt = object.MakeOpt
		local tbl5 = { img = tbl2.tavern }
		tbl4[1] = v4
		tbl4[2] = v5

		do
			local values = table.pack(makeOpt("Selected", "Selected Heroes", tbl5, Color3.fromRGB(185, 130, 255), "CUSTOM", "Only picked heroes below"))
			table.move(values, 1, values.n, 3, tbl4)
		end

		fn9("heroUpgradeScope", dropdown(unitProgression, "Hero upgrade scope", tbl4, config.heroUpgradeScope, function(heroUpgradeScope)
			config.heroUpgradeScope = heroUpgradeScope
		end))

		tbl3.SelectedHeroDD = fn9("selectedHeroes", unitProgression:Dropdown("Selected heroes", function()
			return fn8()
		end, config.selectedHeroes, function(selectedHeroes)
			config.selectedHeroes = selectedHeroes
		end, true))

		fn9("autoApplyDupes", unitProgression:Toggle("Auto apply dupes (+Stars)", config.autoApplyDupes, function(autoApplyDupes)
			config.autoApplyDupes = autoApplyDupes
		end))

		fn9("autoUseScrolls", unitProgression:Toggle("Auto use XP scrolls", config.autoUseScrolls, function(autoUseScrolls)
			config.autoUseScrolls = autoUseScrolls
		end))

		local dropdown2 = unitProgression.Dropdown
		local tbl6 = {}
		local Small = object.MakeOpt("Small", "Small Scroll", object.UIIconMeta("xs_small", tbl2.bag), Color3.fromRGB(130, 220, 145), "SMALL", "Low XP tier")
		local Medium = object.MakeOpt("Medium", "Medium Scroll", object.UIIconMeta("xs_medium", tbl2.bag), Color3.fromRGB(95, 180, 255), "MEDIUM", "Mid XP tier")
		local makeOpt2 = object.MakeOpt
		local xsLarge = object.UIIconMeta("xs_large", tbl2.bag)
		tbl6[1] = Small
		tbl6[2] = Medium

		do
			local values = table.pack(makeOpt2("Large", "Large Scroll", xsLarge, Color3.fromRGB(215, 115, 255), "LARGE", "High XP tier"))
			table.move(values, 1, values.n, 3, tbl6)
		end

		fn9("scrollSizes", dropdown2(unitProgression, "Allowed scroll sizes", tbl6, config.scrollSizes, function(scrollSizes)
			config.scrollSizes = scrollSizes
		end, true))

		fn9("autoSkillTree", unitProgression:Toggle("Auto unlock Skill Tree", config.autoSkillTree, function(autoSkillTree)
			config.autoSkillTree = autoSkillTree
		end))

		fn9("autoAwaken", unitProgression:Toggle("Auto awaken (Evolve)", config.autoAwaken, function(autoAwaken)
			config.autoAwaken = autoAwaken
		end))

		fn9("awakenUseScope", unitProgression:Toggle("Apply scope to Awaken", config.awakenUseScope, function(awakenUseScope)
			config.awakenUseScope = awakenUseScope
		end))

		fn9("autoCraftMedals", unitProgression:Toggle("Auto craft awaken medals", config.autoCraftMedals, function(autoCraftMedals)
			config.autoCraftMedals = autoCraftMedals
		end))

		fn9("autoFocusBond", unitProgression:Toggle("Auto focus Bond XP", config.autoFocusBond, function(autoFocusBond)
			config.autoFocusBond = autoFocusBond
		end))
	end

	v2:Arrange({ { "Auto Summon" }, { "Unit Progression" } })
	local v4 = fn19(v3, "Crests & Pets", tbl2.crest, 1)

	fn9("autoHatchEggs", v4:Toggle("Auto hatch eggs", config.autoHatchEggs, function(autoHatchEggs)
		config.autoHatchEggs = autoHatchEggs
	end))

	do
		local dropdown = v4.Dropdown
		local tbl4 = {}
		local v5 = object.MakeOpt("Pet Egg", "Pet Egg", { img = tbl2.egg }, Color3.fromRGB(255, 210, 90), "EGG", "Standard pet eggs")
		local makeOpt = object.MakeOpt
		local tbl5 = { img = tbl2.beastEgg }
		tbl4[1] = v5

		do
			local values = table.pack(makeOpt("Beast Egg", "Beast Egg", tbl5, Color3.fromRGB(255, 95, 75), "BEAST", "Tailed beast eggs"))
			table.move(values, 1, values.n, 2, tbl4)
		end

		local function fn22(hatchEggTypes)
			config.hatchEggTypes = hatchEggTypes
		end

		fn9("hatchEggTypes", dropdown(v4, "Egg types to hatch", tbl4, config.hatchEggTypes, fn22, true))
	end

	do
		local dropdown = v4.Dropdown
		local tbl4 = {}
		local x1 = object.MakeOpt("x1", "Hatch x1", { img = tbl2.egg }, Color3.fromRGB(160, 175, 200), "x1", "Single hatch")
		local makeOpt = object.MakeOpt
		local tbl5 = { img = tbl2.egg }
		tbl4[1] = x1

		do
			local values = table.pack(makeOpt("x10", "Hatch x10", tbl5, Color3.fromRGB(95, 210, 255), "x10", "Batch hatch up to 10"))
			table.move(values, 1, values.n, 2, tbl4)
		end

		fn9("hatchCount", dropdown(v4, "Hatch amount", tbl4, config.hatchCount, function(hatchCount)
			config.hatchCount = hatchCount
		end))
	end

	fn9("autoEquipBestPet", v4:Toggle("Auto equip best pet", config.autoEquipBestPet, function(autoEquipBestPet)
		config.autoEquipBestPet = autoEquipBestPet
	end))

	fn9("autoSellExtraPets", v4:Toggle("Auto sell extra pets", config.autoSellExtraPets, function(autoSellExtraPets)
		config.autoSellExtraPets = autoSellExtraPets
	end))

	do
		local function fn22(autoFusePets)
			config.autoFusePets = autoFusePets
		end

		fn9("autoFusePets", v4:Toggle("Auto fuse pets", config.autoFusePets, fn22))
	end

	do
		local dropdown = v4.Dropdown
		local tbl4 = {}
		local v5 = object.MakeOpt("All Owned Pets", "All Owned Pets", { img = tbl2.egg }, Color3.fromRGB(95, 210, 155), "ALL", "Fuse any duplicate species")
		local makeOpt = object.MakeOpt
		local tbl5 = { img = tbl2.tavern }
		tbl4[1] = v5

		do
			local values = table.pack(makeOpt("Selected Pets", "Selected Pets Only", tbl5, Color3.fromRGB(255, 195, 75), "PICKED", "Only species selected below"))
			table.move(values, 1, values.n, 2, tbl4)
		end

		fn9("fusePetScope", dropdown(v4, "Fuse scope", tbl4, config.fusePetScope, function(fusePetScope)
			config.fusePetScope = fusePetScope
		end))
	end

	fn9("fusePetTargets", v4:Dropdown("Selected pets to fuse", function()
		return object.BuildPetOptions()
	end, config.fusePetTargets, function(fusePetTargets)
		config.fusePetTargets = fusePetTargets
	end, true))

	do
		local dropdown = v4.Dropdown
		local tbl4 = {}
		local v5 = object.MakeOpt("Shiny First", "Shiny First (Shiny > S > Quality)", object.UIIconMeta("i_star", tbl2.vip), Color3.fromRGB(255, 225, 95), "SHINY", "Prioritize Shiny pet as base")
		local v6 = object.MakeOpt("S Grade First", "S Grade First (S > Shiny > Quality)", object.UIIconMeta("h_trophy", tbl2.crest), Color3.fromRGB(255, 105, 205), "S GRADE", "Prioritize S Grade pet as base")
		local v7 = object.MakeOpt("Shiny Only", "Shiny Only Base", object.UIIconMeta("i_star", tbl2.vip), Color3.fromRGB(255, 215, 70), "ONLY SHINY", "Never fuse into non-Shiny")
		local v8 = object.MakeOpt("S Grade Only", "S Grade Only Base", object.UIIconMeta("h_trophy", tbl2.crest), Color3.fromRGB(255, 90, 195), "ONLY S", "Never fuse into <S grade")
		local makeOpt = object.MakeOpt
		local tbl5 = { img = tbl2.mtoken }
		tbl4[1] = v5
		tbl4[2] = v6
		tbl4[3] = v7
		tbl4[4] = v8

		do
			local values = table.pack(makeOpt("Shiny + S Grade Only", "Shiny + S Grade Only", tbl5, Color3.fromRGB(115, 245, 210), "GOD ROLL", "Strictly Shiny AND S Grade"))
			table.move(values, 1, values.n, 5, tbl4)
		end

		fn9("fuseBaseMode", dropdown(v4, "Fuse base priority", tbl4, config.fuseBaseMode, function(fuseBaseMode)
			config.fuseBaseMode = fuseBaseMode
		end))
	end

	do
		local dropdown = v4.Dropdown
		local tbl4 = {}
		local Shiny = object.MakeOpt("Shiny", "Shiny Pets", object.UIIconMeta("i_star", tbl2.vip), Color3.fromRGB(255, 225, 95), "PROTECT", "Keep all Shiny pets")
		local v5 = object.MakeOpt("S Grade", "S Grade Pets", object.UIIconMeta("h_trophy", tbl2.crest), Color3.fromRGB(255, 105, 205), "PROTECT", "Keep all S Grade pets")
		local v6 = object.MakeOpt("A Grade", "A Grade Pets", object.UIIconMeta("i_star", tbl2.crest), Color3.fromRGB(255, 196, 46), "PROTECT", "Keep all A Grade pets")
		local makeOpt = object.MakeOpt
		local tbl5 = { img = tbl2.awaken }
		tbl4[1] = Shiny
		tbl4[2] = v5
		tbl4[3] = v6

		do
			local values = table.pack(makeOpt("Starred (+1★+)", "Starred (+1★+) Pets", tbl5, Color3.fromRGB(110, 190, 255), "PROTECT", "Keep any pet with stars"))
			table.move(values, 1, values.n, 4, tbl4)
		end

		fn9("fuseProtect", dropdown(v4, "Protected fodder (Never burn)", tbl4, config.fuseProtect, function(fuseProtect)
			config.fuseProtect = fuseProtect
		end, true))
	end

	do
	end

	fn9("autoRollCrest", v4:Toggle("Auto roll crests", config.autoRollCrest, function(autoRollCrest)
		config.autoRollCrest = autoRollCrest
	end))

	do
		local function fn22()
			return fn8()
		end

		local function fn23(crestTargetUnit)
			config.crestTargetUnit = crestTargetUnit
		end

		tbl3.CrestUnitDD = fn9("crestTargetUnit", v4:Dropdown("Crest target unit", fn22, config.crestTargetUnit, fn23))
	end

	do
		local dropdown = v4.Dropdown
		local tbl4 = {}
		local Epic = object.MakeOpt("Epic", "Epic", { img = tbl2.crest }, Color3.fromRGB(196, 96, 255), "TIER 2", "Stop at Epic+")
		local Legendary = object.MakeOpt("Legendary", "Legendary", { img = tbl2.crest }, Color3.fromRGB(255, 196, 46), "TIER 3", "Stop at Legendary+")
		local Mythic = object.MakeOpt("Mythic", "Mythic", { img = tbl2.crest }, Color3.fromRGB(255, 70, 110), "TIER 4", "Stop at Mythic+")
		local makeOpt = object.MakeOpt
		local tbl5 = { img = tbl2.crest }
		tbl4[1] = Epic
		tbl4[2] = Legendary
		tbl4[3] = Mythic

		do
			local values = table.pack(makeOpt("Secret", "Secret", tbl5, Color3.fromRGB(110, 255, 195), "TIER 5", "Roll for Secret crest"))
			table.move(values, 1, values.n, 4, tbl4)
		end

		fn9("crestStopRarity", dropdown(v4, "Stop at crest rarity", tbl4, config.crestStopRarity, function(crestStopRarity)
			config.crestStopRarity = crestStopRarity
		end))
	end

	do
		local dropdown = v4.Dropdown
		local tbl4 = {}
		local Common = object.MakeOpt("Common", "Common", { img = tbl2.crest }, Color3.fromRGB(176, 176, 196), "SKIP 1", "Auto skip Common")
		local Epic = object.MakeOpt("Epic", "Epic", { img = tbl2.crest }, Color3.fromRGB(196, 96, 255), "SKIP 2", "Auto skip Epic")
		local Legendary = object.MakeOpt("Legendary", "Legendary", { img = tbl2.crest }, Color3.fromRGB(255, 196, 46), "SKIP 3", "Auto skip Legendary")
		local makeOpt = object.MakeOpt
		local tbl5 = { img = tbl2.crest }
		tbl4[1] = Common
		tbl4[2] = Epic
		tbl4[3] = Legendary

		do
			local values = table.pack(makeOpt("Mythic", "Mythic", tbl5, Color3.fromRGB(255, 70, 110), "SKIP 4", "Auto skip Mythic"))
			table.move(values, 1, values.n, 4, tbl4)
		end

		fn9("crestSkipRarities", dropdown(v4, "Crest skip rarities", tbl4, config.crestSkipRarities, function(crestSkipRarities)
			config.crestSkipRarities = crestSkipRarities
		end, true))
	end

	v4:Button("Sync Crest Skip Now", "Sync", function()
		local tbl4 = { Common = 1, Epic = 2, Legendary = 3 }
		tbl4.Mythic = 4
		local tbl5 = {}
		local v5 = ipairs
		local crestSkipRarities = config.crestSkipRarities or {}

		for _, crestSkipRarity in v5(crestSkipRarities) do
			tbl5[crestSkipRarity] = true
		end

		local Setting = fn5("Setting")

		if Setting then
			for k, value in pairs(tbl4) do
				Setting:FireServer("crestSkip", { value, tbl5[k] == true })
			end
		end

		fn12("Crests", fn4("Synced crest skip settings", "Đã đồng bộ lọc bỏ qua Ấn"), "ok")
	end)

	do
		local gearManager = fn19(v3, "Gear Manager", tbl2.smith, 2)

		local function fn22(autoCraftGear)
			config.autoCraftGear = autoCraftGear
		end

		fn9("autoCraftGear", gearManager:Toggle("Auto craft gear", config.autoCraftGear, fn22))

		local function fn23()
			return object.BuildCraftOptions()
		end

		local function fn24(craftGearItems)
			config.craftGearItems = craftGearItems
		end

		fn9("craftGearItems", gearManager:Dropdown("Gear to craft", fn23, config.craftGearItems, fn24, true))

		fn9("craftStopOnSX", gearManager:Toggle("Skip craft if S/X owned", config.craftStopOnSX, function(craftStopOnSX)
			config.craftStopOnSX = craftStopOnSX
		end))

		local function fn25(minFragReserve)
			config.minFragReserve = minFragReserve
		end

		fn9("minFragReserve", gearManager:Slider("Min fragments reserve", 0, 2000, config.minFragReserve, fn25, " Frags", 25))

		fn9("autoUpgradeGear", gearManager:Toggle("Auto upgrade gear (+1 to +5)", config.autoUpgradeGear, function(autoUpgradeGear)
			config.autoUpgradeGear = autoUpgradeGear
		end))

		local dropdown = gearManager.Dropdown
		local tbl4 = {}
		local v5 = object.MakeOpt("Equipped (Team)", "Equipped (Team)", object.UIIconMeta("h_sword", tbl2.breaker), Color3.fromRGB(95, 200, 255), "EQUIPPED", "Active squad gear")
		local v6 = object.MakeOpt("Bag Only", "Bag Only (Unequipped)", { img = tbl2.bag }, Color3.fromRGB(255, 195, 75), "BAG", "Inventory unequipped gear")
		local makeOpt = object.MakeOpt
		local hHammer = object.UIIconMeta("h_hammer", tbl2.smith)
		tbl4[1] = v5
		tbl4[2] = v6

		do
			local values = table.pack(makeOpt("All Gear", "All Gear (Equipped + Bag)", hHammer, Color3.fromRGB(165, 240, 130), "ALL", "Equipped first, then bag"))
			table.move(values, 1, values.n, 3, tbl4)
		end

		fn9("upgradeGearScope", dropdown(gearManager, "Upgrade gear scope", tbl4, config.upgradeGearScope, function(upgradeGearScope)
			config.upgradeGearScope = upgradeGearScope
		end))

		fn9("upgradeMaxLevel", gearManager:Slider("Target upgrade level", 1, 5, config.upgradeMaxLevel, function(upgradeMaxLevel)
			config.upgradeMaxLevel = upgradeMaxLevel
		end, "", 1))

		fn9("upgradeMinRarity", gearManager:Dropdown("Min rarity to upgrade", function()
			return object.BuildGearRarityOptions(true)
		end, config.upgradeMinRarity, function(upgradeMinRarity)
			config.upgradeMinRarity = upgradeMinRarity
		end))

		fn9("autoSalvageGear", gearManager:Toggle("Auto salvage trash gear", config.autoSalvageGear, function(autoSalvageGear)
			config.autoSalvageGear = autoSalvageGear
		end))

		fn9("salvageGearRarities", gearManager:Dropdown("Salvage gear rarities", function()
			return object.BuildGearRarityOptions(true)
		end, config.salvageGearRarities, function(salvageGearRarities)
			config.salvageGearRarities = salvageGearRarities
		end, true))

		fn9("keepSXGear", gearManager:Toggle("Keep S/X grade gear", config.keepSXGear, function(keepSXGear)
			config.keepSXGear = keepSXGear
		end))

		fn9("autoReforgeGear", gearManager:Toggle("Auto reforge worn gear", config.autoReforgeGear, function(autoReforgeGear)
			config.autoReforgeGear = autoReforgeGear
		end))

		local dropdown2 = gearManager.Dropdown
		local tbl5 = {}
		local v7 = object.MakeOpt("B", "Grade B", object.UIIconMeta("h_hammer", tbl2.smith), Color3.fromRGB(90, 220, 110), "B", "Good roll")
		local v8 = object.MakeOpt("A", "Grade A", object.UIIconMeta("h_hammer", tbl2.smith), Color3.fromRGB(255, 196, 46), "A", "High roll")
		local v9 = object.MakeOpt("S", "Grade S", object.UIIconMeta("h_trophy", tbl2.crest), Color3.fromRGB(255, 90, 200), "S", "Top roll")
		local makeOpt2 = object.MakeOpt
		local tbl6 = { img = tbl2.mtoken }
		tbl5[1] = v7
		tbl5[2] = v8
		tbl5[3] = v9

		do
			local values = table.pack(makeOpt2("X", "Grade X", tbl6, Color3.fromRGB(115, 245, 225), "X", "Perfect roll"))
			table.move(values, 1, values.n, 4, tbl5)
		end

		local v10 = table.pack(dropdown2(gearManager, "Stop at gear grade", tbl5, config.reforgeStopGrade, function(reforgeStopGrade)
			config.reforgeStopGrade = reforgeStopGrade
		end))

		fn9("reforgeStopGrade", table.unpack(v10, 1, v10.n))

		local function fn26(minOreReserve)
			config.minOreReserve = minOreReserve
		end

		fn9("minOreReserve", gearManager:Slider("Min ore reserve", 0, 5000, config.minOreReserve, fn26, " Ore", 50))
	end

	v3:Arrange({ { "Crests & Pets" }, { "Gear Manager" } })
	local fn22 = nil
	local fn23 = nil
	local fn24 = nil
	local v5

	do
		local tab2 = vxezeHubWindow:Tab("Passive & Shop", "coins")
		local v6 = tab2:Sub("Claims & Tavern")
		v5 = tab2:Sub("Ramen & Shops")
		local v7 = fn19(v6, "Auto Claim & Codes", tbl2.chest, 1)

		fn9("autoClaimDaily", v7:Toggle("Auto claim Daily", config.autoClaimDaily, function(autoClaimDaily)
			config.autoClaimDaily = autoClaimDaily
		end))

		fn9("autoClaimQuests", v7:Toggle("Auto claim Quests", config.autoClaimQuests, function(autoClaimQuests)
			config.autoClaimQuests = autoClaimQuests
		end))

		fn9("autoClaimQuestBonus", v7:Toggle("Auto claim Quest Bonus", config.autoClaimQuestBonus, function(autoClaimQuestBonus)
			config.autoClaimQuestBonus = autoClaimQuestBonus
		end))

		fn9("autoClaimAchievements", v7:Toggle("Auto claim Achievements", config.autoClaimAchievements, function(autoClaimAchievements)
			config.autoClaimAchievements = autoClaimAchievements
		end))

		fn9("autoClaimIndex", v7:Toggle("Auto claim Index", config.autoClaimIndex, function(autoClaimIndex)
			config.autoClaimIndex = autoClaimIndex
		end))

		fn9("autoClaimOffline", v7:Toggle("Auto claim offline rewards", config.autoClaimOffline, function(autoClaimOffline)
			config.autoClaimOffline = autoClaimOffline
		end))

		fn9("autoClaimGuild", v7:Toggle("Auto claim Guild quests & rewards", config.autoClaimGuild, function(autoClaimGuild)
			config.autoClaimGuild = autoClaimGuild
			state.lastGuildViewAt = 0
		end))

		local dropdown = v7.Dropdown
		local tbl4 = {}
		local v8 = object.MakeOpt("Guild Quests", "Guild Quests", { img = tbl2.tavern }, Color3.fromRGB(255, 200, 75), "QUESTS", "Claim completed guild quests")
		local v9 = object.MakeOpt("Guild Milestones", "Guild Milestones", object.UIIconMeta("h_trophy", tbl2.crest), Color3.fromRGB(95, 225, 255), "MILESTONES", "Claim guild milestones")
		local v10 = object.MakeOpt("Guild Chest", "Guild Chest", { img = tbl2.chest }, Color3.fromRGB(115, 235, 130), "CHEST", "Claim unlocked guild chest")
		local v11 = object.MakeOpt("Guild Check-In", "Guild Check-In", object.UIIconMeta("i_daily", tbl2.gem), Color3.fromRGB(190, 130, 255), "DAILY", "Guild daily check-in")
		local makeOpt = object.MakeOpt
		local tbl5 = { img = tbl2.wbDevil }
		tbl4[1] = v8
		tbl4[2] = v9
		tbl4[3] = v10
		tbl4[4] = v11

		do
			local values = table.pack(makeOpt("Guild Boss Loot", "Guild Boss Loot", tbl5, Color3.fromRGB(255, 95, 110), "BOSS", "Claim pending guild boss loot"))
			table.move(values, 1, values.n, 5, tbl4)
		end

		fn9("guildClaimTypes", dropdown(v7, "Guild claim types", tbl4, config.guildClaimTypes, function(guildClaimTypes)
			config.guildClaimTypes = guildClaimTypes
		end, true))

		v7:Button("Claim Group Gift", "Claim", function()
			task.spawn(function()
				local Claim = fn6("Claim")

				if Claim then
					local ok, result = pcall(Claim.InvokeServer, Claim, "group")
					local v12 = ok
					local str2, str3

					if not (v12 and type(result) == "table") then
						str2 = "Error"

						if not (v12) then
							str3 = "info"
							fn12("Group Gift", str2, str3)
							return
						end

						if not (result and result.ok) then
							str3 = "info"
							fn12("Group Gift", str2, str3)
							return
						end

						str3 = "ok"
					elseif result.ok then
						str2 = fn4("Claimed!", "Đã nhận!")

						if not (str2) then
							str2 = tostring(result.msg)

							if not (result and result.ok) then
								str3 = "info"
								fn12("Group Gift", str2, str3)
								return
							end

							str3 = "ok"
						elseif result and result.ok then
							str3 = "ok"
						else
							str3 = "info"
						end
					else
						str2 = tostring(result.msg)

						if not (result and result.ok) then
							str3 = "info"
							fn12("Group Gift", str2, str3)
							return
						end

						str3 = "ok"
					end

					fn12("Group Gift", str2, str3)
				end
			end)
		end)

		v7:Button("Claim All Rewards Now", "Claim All", function()
			task.spawn(function()
				if fn22 then
					local v12 = fn22(true)
					fn12("Claim All", fn4("Checked & claimed rewards (" .. v12 .. ")", "Đã kiểm tra & nhận thưởng (" .. v12 .. ")"), "ok")
				end
			end)
		end)

		local input = v7:Input("Giftcode", "Enter code...", function() end)
		input.Skip = true

		v7:Button("Redeem Code", "Redeem", function()
			local str2 = tostring(input.Value or ""):gsub("^%s*(.-)%s*$", "%1"):upper()
			if str2 == "" then
				return fn12("Code", fn4("Enter a code first", "Hãy nhập mã code trước"), "warn")
			end

			task.spawn(function()
				local Code = fn6("Code")

				if Code then
					local ok, result = pcall(Code.InvokeServer, Code, str2)
					if ok and type(result) == "table" and result.ok then
						fn12("Code", fn4("Redeemed: ", "Đã nhận code: ") .. str2, "ok")
						return
					end
					local v12 = tostring
					local msg

					if type(result) == "table" then
						msg = result.msg

						if not msg then
							msg = "Invalid code"
							fn12("Code", v12(msg), "err")
							return
						end
					else
						msg = "Invalid code"
					end

					fn12("Code", v12(msg), "err")
				end
			end)

			return
		end)

		local smartTavern = fn19(v6, "Smart Tavern", tbl2.tavern, 2)

		fn9("autoTavern", smartTavern:Toggle("Auto collect & send Tavern", config.autoTavern, function(autoTavern)
			config.autoTavern = autoTavern
		end))

		fn9("tavernFreeReroll", smartTavern:Toggle("Auto free weekly reroll", config.tavernFreeReroll, function(tavernFreeReroll)
			config.tavernFreeReroll = tavernFreeReroll
		end))

		local dropdown2 = smartTavern.Dropdown
		local tbl6 = {}
		local gems = object.MakeOpt("gems", "Gems", object.UIIconMeta("i_gem", tbl2.gem), Color3.fromRGB(90, 220, 255), "GEMS", "Prioritize gem missions")
		local mats = object.MakeOpt("mats", "Materials / Ore", object.UIIconMeta("h_ore", tbl2.smith), Color3.fromRGB(255, 185, 85), "MATS", "Prioritize upgrade materials")
		local makeOpt2 = object.MakeOpt
		local tbl7 = { img = tbl2.ramen }
		tbl6[1] = gems
		tbl6[2] = mats

		do
			local values = table.pack(makeOpt2("food", "Ramen Ingredients", tbl7, Color3.fromRGB(120, 230, 140), "FOOD", "Prioritize cooking ingredients"))
			table.move(values, 1, values.n, 3, tbl6)
		end

		fn9("tavernRewardTypes", dropdown2(smartTavern, "Preferred reward types", tbl6, config.tavernRewardTypes, function(tavernRewardTypes)
			config.tavernRewardTypes = tavernRewardTypes
		end, true))

		smartTavern:Button("Run Tavern Cycle Now", "Run", function()
			task.spawn(function()
				if fn23 then
					local v12 = fn23()
					fn12("Tavern", fn4("Processed Tavern (sent: " .. v12 .. ")", "Đã xử lý Quán rượu (gửi: " .. v12 .. ")"), "ok")
				end
			end)
		end)

		v6:Arrange({ { "Auto Claim & Codes" }, { "Smart Tavern" } })
	end

	do
		local ramenKitchen = fn19(v5, "Ramen Kitchen", tbl2.ramen, 1)

		fn9("autoRamen", ramenKitchen:Toggle("Auto cook & eat Ramen", config.autoRamen, function(autoRamen)
			config.autoRamen = autoRamen
		end))

		local function fn25(ramenMeal)
			config.ramenMeal = ramenMeal
		end

		fn9("ramenMeal", ramenKitchen:Dropdown("Preferred meal", object.MealRichOptions, config.ramenMeal, fn25))

		fn9("autoCookExtra", ramenKitchen:Toggle("Auto cook extra meals", config.autoCookExtra, function(autoCookExtra)
			config.autoCookExtra = autoCookExtra
		end))

		ramenKitchen:Button("Cook & Eat Now", "Cook/Eat", function()
			task.spawn(function()
				if fn24 then
					local v6 = fn24()
					local v7, str2

					if v6 then
						v7 = fn4("Cooked / Ate Ramen!", "Đã nấu / ăn mì Ramen!")

						if v7 then
							str2 = "ok"
						else
							v7 = fn4("Missing ingredients or meal already active", "Thiếu nguyên liệu hoặc đang có buff mì")

							if v6 then
								str2 = "ok"
								fn12("Ramen", v7, str2)
								return
							end

							str2 = "info"
						end
					else
						v7 = fn4("Missing ingredients or meal already active", "Thiếu nguyên liệu hoặc đang có buff mì")

						if v6 then
							str2 = "ok"
							fn12("Ramen", v7, str2)
							return
						end

						str2 = "info"
					end

					fn12("Ramen", v7, str2)
				end
			end)
		end)
	end

	do
		local v6 = fn19(v5, "Token Shops & Auction", tbl2.auction, 2)

		fn9("autoGuildShop", v6:Toggle("Auto buy Guild shop", config.autoGuildShop, function(autoGuildShop)
			config.autoGuildShop = autoGuildShop
		end))

		fn9("guildShopItems", v6:Dropdown("Guild shop items", object.GuildShopRichOptions, config.guildShopItems, function(guildShopItems)
			config.guildShopItems = guildShopItems
		end, true))

		fn9("autoArenaShop", v6:Toggle("Auto buy Arena shop", config.autoArenaShop, function(autoArenaShop)
			config.autoArenaShop = autoArenaShop
		end))

		fn9("arenaShopItems", v6:Dropdown("Arena shop items", object.ArenaShopRichOptions, config.arenaShopItems, function(arenaShopItems)
			config.arenaShopItems = arenaShopItems
		end, true))

		local function fn25(autoAuctionWatch)
			config.autoAuctionWatch = autoAuctionWatch
			state.auctionLockedUntil = 0
		end

		fn9("autoAuctionWatch", v6:Toggle("Auto watch Auction (Lv 50+)", config.autoAuctionWatch, fn25))

		fn9("maxAuctionBid", v6:Slider("Max auction bid (Gems)", 1000, 100000, config.maxAuctionBid, function(maxAuctionBid)
			config.maxAuctionBid = maxAuctionBid
		end, " Gems", 500))

		v5:Arrange({ { "Ramen Kitchen" }, { "Token Shops & Auction" } })
		local tab2 = vxezeHubWindow:Tab("System", "settings")
		local v7 = tab2:Sub("AFK & Performance")
		local Interface = tab2:Sub("Interface")
		local Config = tab2:Sub("Config")
		local v8 = fn19(v7, "Anti-AFK & Server", tbl2.guild, 1)

		fn9("antiAfk", v8:Toggle("Anti-AFK (Input + VirtualUser)", config.antiAfk, function(antiAfk)
			config.antiAfk = antiAfk
		end))

		fn9("blockAfkRejoin", v8:Toggle("Block game AFK rejoin", config.blockAfkRejoin, function(blockAfkRejoin)
			config.blockAfkRejoin = blockAfkRejoin
		end))

		v8:Button("Server hop (Least players)", "Hop", hop)

		v8:Button("Rejoin current server", "Rejoin", function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, localPlayer)
		end)

		local v9 = fn19(v7, "Visuals & FPS Boost", tbl2.cosmetic, 2)

		fn9("lowFxMode", v9:Toggle("Low FX mode (Game settings)", config.lowFxMode, function(lowFxMode)
			config.lowFxMode = lowFxMode
			local flag = not lowFxMode
			fn21("shake", flag)
			fn21("nums", flag)
			fn21("flash", flag)
			fn21("cutin", flag)
			local n

			if lowFxMode then
				n = 1
			else
				n = 2
			end

			fn21("fx", n)
		end))

		local function fn26(blackoutMode)
			config.blackoutMode = blackoutMode
			str(blackoutMode)
		end

		fn9("blackoutMode", v9:Toggle("Ultra AFK blackout screen", config.blackoutMode, fn26))

		fn9("hideChatPulls", v9:Toggle("Hide summon chat lines", config.hideChatPulls, function(hideChatPulls)
			config.hideChatPulls = hideChatPulls
			local flag = not hideChatPulls
			fn21("chatMythic", flag)
			fn21("chatSecret", flag)
		end))

		v7:Arrange({ { "Anti-AFK & Server" }, { "Visuals & FPS Boost" } })
		vxezeHubWindow:Settings(Interface)
		vxezeHubWindow:Config(Config)
		local tbl4 = {}
		local list = {}

		for _, value in pairs(tbl2) do
			if not tbl4[value] then
				tbl4[value] = true
				table.insert(list, value)
			end
		end

		task.spawn(function()
			pcall(function()
				game:GetService("ContentProvider"):PreloadAsync(list)
			end)
		end)

		if vxezeHubWindow.Gui then
			local iGem = object.UIIconMeta("i_gem", tbl2.gem)
			local rectOffset = iGem._rectOffset or Vector2.new(0, 120)
			local rectSize = iGem._rectSize or Vector2.new(96, 96)

			for _, descendant in ipairs(vxezeHubWindow.Gui:GetDescendants()) do
				if descendant:IsA("ImageLabel") and tbl4[descendant.Image] then
					descendant.ResampleMode = Enum.ResamplerMode.Pixelated

					if descendant.Image == tbl2.gem then
						descendant.ImageRectOffset = rectOffset
						descendant.ImageRectSize = rectSize
						descendant.ScaleType = Enum.ScaleType.Fit
					end
				end
			end
		end

		local function fn27()
			local field = tbl.Field

			if field then
				if type(field.views) ~= "table" then
					return nil
				end
				local list2 = {}

				for k, view in pairs(field.views) do
					if type(view) == "table" and view.side == "foe" and view.alive then
						table.insert(list2, { id = k, hp = tonumber(view.hp) or 0, boss = view.boss == true })
					end
				end

				if #list2 ~= 0 then
					local targetPriority = config.targetPriority

					table.sort(list2, function(a, b)
						if not (targetPriority ~= "Boss > Lowest HP" and targetPriority ~= "Boss > Highest HP" or a.boss == b.boss) then
							return a.boss
						end

						if targetPriority ~= "Boss > Highest HP" and targetPriority ~= "Highest HP" then
							return a.hp < b.hp
						end
						return a.hp > b.hp
					end)

					return list2[1]
				end
			end

			return nil
		end

		local function fn28()
			local field = tbl.Field

			if field then
				if type(field.views) ~= "table" then
					return false
				end

				for _, view in pairs(field.views) do
					if type(view) == "table" and view.side == "foe" and view.alive and view.boss then
						return true
					end
				end
			end

			return false
		end

		local tbl5 = {
			["Balanced (Revive > Heal > ATK > Bars)"] = {
				revive = 100,
				fullheal = 90,
				partyheal = 85,
				heal = 80,
				surge = 75,
				atk = 70,
				bars = 60,
				hp = 45,
				chest = 30,
				pact = 10,
			},
			["Full Damage (ATK > Surge > Bars)"] = {
				surge = 100,
				atk = 95,
				bars = 85,
				pact = 65,
				fullheal = 55,
				partyheal = 50,
				revive = 45,
				heal = 40,
				hp = 30,
				chest = 20,
			},
			["Survival (Revive > Heal > HP)"] = {
				revive = 100,
				fullheal = 95,
				partyheal = 92,
				heal = 88,
				hp = 78,
				surge = 60,
				atk = 55,
				bars = 45,
				chest = 25,
				pact = 1,
			},
		}

		local function fn29(arg)
			local v10 = arg

			if state.alive then
				if type(v10) ~= "table" then
					return
				end
				local Dungeon = fn6("Dungeon")
				if not Dungeon then
					return
				end

				if config.dungeonAutoMini and type(v10.def) == "table" and type(v10.def.who) == "table" then
					local userId

					if localPlayer then
						userId = localPlayer.UserId or 0
					else
						userId = 0
					end

					local find = table.find
					local who = v10.def.who

					if find(who, userId) or table.find(v10.def.who, 0) then
						local lastDungeonActKey = "dodge:" .. tostring(v10.def.k or v10.round or 0)

						if state.lastDungeonActKey ~= lastDungeonActKey then
							state.lastDungeonActKey = lastDungeonActKey
							local aim = tonumber(v10.def.zone) or 0.6

							local function fn30()
								task.wait(0.05)
								pcall(Dungeon.InvokeServer, Dungeon, "act", { a = "dodge", aim = aim })
							end

							task.spawn(fn30)
						end
					end
				end

				if config.autoDungeon and v10.wait == true and v10.actor ~= nil then
					local userId

					if localPlayer then
						userId = localPlayer.UserId or 0
					else
						userId = 0
					end

					if v10.owner == nil or v10.owner == userId then
						local format = string.format
						local v11 = tostring
						local actor = v10.actor
						local lastDungeonActKey = format("turn:%s:%s", tostring(v10.round), v11(actor))

						if state.lastDungeonActKey ~= lastDungeonActKey or not (os.clock() - state.lastDungeonActAt < 1.2) then
							state.lastDungeonActKey = lastDungeonActKey
							state.lastDungeonActAt = os.clock()
							local v12 = ipairs
							local bars = v10.bars or {}
							local n = 0
							local n2 = 3

							for _, bar in v12(bars) do
								if bar[1] == v10.actor then
									n = tonumber(bar[2]) or 0
									n2 = tonumber(bar[3]) or 3
									break
								end
							end

							local v13 = ipairs
							local skills = v10.skills or {}
							local flag = false

							for _, skill in v13(skills) do
								if skill[1] == userId or skill[1] == 0 then
									flag = (tonumber(skill[4]) or 0) <= 0
									break
								end
							end

							local str2

							if config.dungeonAction ~= "Smart (Ult > Skill > Attack)" then
								local str3 = "attack"

								if config.dungeonAction == "Skill > Attack" then
									local str4 = "attack"

									if flag then
										str2 = "skill"
									else
										str2 = str4
									end
								else
									str2 = str3
								end
							elseif n2 <= n then
								str2 = "ult"
							else
								local str3 = "attack"

								if flag then
									str2 = "skill"
								else
									str2 = str3
								end
							end

							local n3

							if config.dungeonAutoMini then
								local v14 = tonumber
								n3 = v14(v10.zone) or 0.6
							else
								n3 = 0.6
							end

							local function fn30()
								task.wait(0.15)
								pcall(Dungeon.InvokeServer, Dungeon, "act", { a = str2, aim = n3 })
							end

							task.spawn(fn30)
						end

						return
					end
				end
			end
		end

		local function fn30(arg)
			if state.alive and config.dungeonAutoBoon then
				if type(arg) == "table" and type(arg.options) == "table" then
					local n = os.clock() - state.lastBoonAt

					if not (n < 0.8) then
						state.lastBoonAt = os.clock()
						local balancedReviveHealAtkBars = tbl5[config.dungeonBoonPreset] or tbl5["Balanced (Revive > Heal > ATK > Bars)"]
						local n2 = 1
						local n3 = -999

						for i, option in ipairs(arg.options) do
							local balancedReviveHealAtkBar = balancedReviveHealAtkBars[option.id] or 50

							if option.tier == "rare" then
								balancedReviveHealAtkBar += 15
							end

							if n3 < balancedReviveHealAtkBar then
								n2 = i
								n3 = balancedReviveHealAtkBar
							end
						end

						local Dungeon = fn6("Dungeon")

						if Dungeon then
							local spawn, fn31

							repeat
								spawn = task.spawn

								fn31 = function()
									task.wait(0.2)
									pcall(Dungeon.InvokeServer, Dungeon, "boon", n2)
								end
							until n ~= -1

							spawn(fn31)
						end
					end
				end

				return
			end
		end

		local function fn31(arg)
			local v10 = arg

			if state.alive and config.autoDungeon then
				if type(v10) == "table" and not (os.clock() - state.lastDraftPickAt < 0.6) then
					local Dungeon = fn6("Dungeon")

					if Dungeon then
						if v10.stage == "draft" and not v10.picked and type(v10.options) == "table" and #v10.options > 0 then
							state.lastDraftPickAt = os.clock()
							local defs = tbl.Defs
							local n = 1
							local n2 = -1

							for i, option in ipairs(v10.options) do
								local chars, rarity

								if defs then
									chars = defs.Chars

									if chars then
										chars = defs.Chars[option]

										if chars then
											rarity = chars.rarity or 1
										else
											rarity = 1
										end
									else
										rarity = 1
									end
								else
									chars = defs
									rarity = 1
								end

								local n3 = rarity * 10
								local flag = config.dungeonDraftPref == "DPS First"

								if flag then
									flag = chars

									if flag then
										flag = chars.class == "fighter"

										if flag then
											if flag then
												n3 += 25
											elseif config.dungeonDraftPref == "Healer First" and chars and chars.class == "healer" then
												n3 += 25
											end
										elseif chars.class == "ranged" then
											n3 += 25
										elseif config.dungeonDraftPref == "Healer First" and chars and chars.class == "healer" then
											n3 += 25
										end
									elseif flag then
										n3 += 25
									elseif config.dungeonDraftPref == "Healer First" and chars and chars.class == "healer" then
										n3 += 25
									end
								elseif flag then
									n3 += 25
								elseif config.dungeonDraftPref == "Healer First" and chars and chars.class == "healer" then
									n3 += 25
								end

								if n2 < n3 then
									n = i
									n2 = n3
								end
							end

							local function fn32()
								pcall(Dungeon.InvokeServer, Dungeon, "pick", n)
							end

							task.spawn(fn32)
							return
						end

						if not (v10.stage ~= "weapon" or v10.picked) then
							local flag = type(v10.weapons) == "table"

							if flag and #v10.weapons > 0 then
								state.lastDraftPickAt = os.clock()

								local function fn32()
									pcall(Dungeon.InvokeServer, Dungeon, "weapon", 1)
								end

								task.spawn(fn32)
							end
						end
					end
				end

				return
			end
		end

		fn22 = function(arg)
			local v10 = arg
			local Claim = fn6("Claim")
			local Guild = fn6("Guild")
			local meta = tbl.Meta
			local v11 = fn13()
			if not (Claim) then
				return 0
			end

			if not (v11) then
				return 0
			end
			local skip22 = false
			local skip23 = false
			local skip21 = false
			local skip20 = false
			local skip11 = false
			local skip12 = false
			local skip8 = false
			local skip7 = false
			local skip5 = false
			local skip6 = false
			local skip4 = false
			local skip3 = false
			local skip2 = false
			local skip = false
			local tbl6 = {}

			if meta then
				local kind = type(meta.Claimable)

				if kind == "function" then
					local v12, v13 = fn2(meta.Claimable, v11)

					if v12 and type(v13) == "table" then
						tbl6 = v13
					end
				end
			end

			if v10 then
				skip = true
			end

			local n

			if not skip then
				n = 0

				if not config.autoClaimDaily then
					skip2 = true
				end
			end

			if not skip2 then
				n = 0

				if tbl6.daily then
					local ok, result = pcall(Claim.InvokeServer, Claim, "daily")

					if ok and type(result) == "table" and result.ok then
						n = 1
					end
				end

				if v10 then
					skip3 = true
				end
			end

			if not skip3 and not config.autoClaimQuests then
				skip4 = true
			end

			if not skip4 and tbl6.missions then
				local ok, result = pcall(Claim.InvokeServer, Claim, "all")

				if ok and type(result) == "table" and result.ok then
					n += 1

					if v10 then
						skip5 = true
					else
						skip6 = true
					end
				end
			end

			if not skip6 and not skip5 and v10 then
				skip5 = true
			end

			if not skip5 and not config.autoClaimQuestBonus then
				skip7 = true
			end

			if not skip7 and type(v11.quest) == "table" and not v11.quest.bonus and meta and type(meta.Missions) == "table" then
				local day = v11.quest.day

				if type(meta.Day) == "function" then
					local v12
					v12, day = fn2(meta.Day)

					if not v12 then
						skip8 = true
					end
				end

				if not skip8 then
					if v11.quest.day == day then
						local v12 = ipairs
						local flag = true
						local skip10 = false
						local skip9 = false

						for _, mission in v12(meta.Missions) do
							local n2 = tonumber(v11.quest.prog and v11.quest.prog[mission.stat]) or 0
							local goal = mission.goal

							if goal then
								if n2 < goal then
									skip9 = true
									break
								end
							elseif n2 < 1 then
								skip9 = true
								break
							end
						end

						if not skip9 then
							skip10 = true
						end

						if not skip10 then
							flag = false
						end

						local n2

						if flag then
							local ok, result = pcall(Claim.InvokeServer, Claim, "bonus")

							if not (ok) then
								n2 = n
							elseif type(result) ~= "table" then
								n2 = n
							elseif result.ok then
								n2 = n + 1
							else
								n2 = n
							end
						else
							n2 = n
						end

						n = n2
					end

					skip8 = true
				end
			end

			if not skip8 and not meta then
				if v10 then
					skip11 = true
				else
					skip12 = true
				end
			end

			if not skip12 and not skip11 then
				local skip17 = false

				if type(meta.Milestones) == "table" then
					local skip15 = false
					local skip16 = false
					local skip14 = false
					local skip13 = false
					local autoClaimAchievements

					if not v10 then
						autoClaimAchievements = config.autoClaimAchievements

						if not autoClaimAchievements then
							skip13 = true
						end
					end

					if not skip13 then
						autoClaimAchievements = tbl6.milestones

						if v10 then
							skip14 = true
						end
					end

					local autoClaimIndex

					if not skip14 then
						autoClaimIndex = config.autoClaimIndex

						if not autoClaimIndex then
							if autoClaimAchievements then
								skip15 = true
							else
								skip16 = true
							end
						end
					end

					if not skip16 and not skip15 then
						autoClaimIndex = tbl6.index

						if autoClaimAchievements then
							skip15 = true
						end
					end

					if not skip15 and not autoClaimIndex then
						skip17 = true
					end

					if not skip17 then
						local flag

						for _, milestone in ipairs(meta.Milestones) do
							local skip19 = false
							local skip18 = false
							local flag2 = milestone.sec == "index"

							if flag2 then
								flag = autoClaimIndex

								if flag then
									skip18 = true
								end
							end

							if not skip18 then
								flag = not flag2

								if not flag2 then
									if not (autoClaimAchievements) then
										continue
									end
									skip19 = true
								end
							end

							if not skip19 and not flag then
								continue
							end

							if v11.ms and v11.ms[milestone.id] then
								continue
							end
							local v12, v13 = fn2(meta.MilestoneProgress, v11, milestone)

							if v12 and tonumber(v13) then
								local goal = milestone.goal

								if goal then
									if not (goal <= v13) then
										continue
									end
								elseif not (v13 >= 1) then
									continue
								end

								local ok, result = pcall(Claim.InvokeServer, Claim, "milestone", milestone.id)

								if ok and type(result) == "table" and result.ok then
									n += 1
								end
							end
						end
					end
				end

				if v10 then
					skip11 = true
				end
			end

			local autoClaimOffline

			if not skip11 then
				autoClaimOffline = config.autoClaimOffline

				if autoClaimOffline then
					skip20 = true
				else
					skip21 = true
				end
			end

			if not skip21 and not skip20 then
				autoClaimOffline = v10
			end

			if not skip21 and ((tonumber(v11.best) or 0) >= 1 and type(v11.off) == "table") then
				local flag = (v11.off.gems or 0) > 0

				if not flag then
					flag = (v11.off.kills or 0) > 0
				end

				if flag then
					local ok, result = pcall(Claim.InvokeServer, Claim, "offline")

					if ok and type(result) == "table" and result.ok then
						n += 1

						if v10 then
							skip22 = true
						else
							skip23 = true
						end
					end
				end
			end

			if not skip23 and not skip22 and v10 then
				skip22 = true
			end

			if not skip22 and not config.autoClaimGuild then
				return n
			end

			if not (Guild) then
				return n
			end

			if type(v11.guild) ~= "string" then
				return n
			end

			if v11.guild == "" then
				return n
			end
			local tbl7 = {}

			if v10 then
				tbl7["Guild Quests"] = true
				tbl7["Guild Milestones"] = true
				tbl7["Guild Chest"] = true
				tbl7["Guild Check-In"] = true
				tbl7["Guild Boss Loot"] = true
			else
				local v12 = ipairs
				local guildClaimTypes = config.guildClaimTypes or {}

				for _, guildClaimType in v12(guildClaimTypes) do
					tbl7[guildClaimType] = true
				end
			end

			if next(tbl7) == nil then
				return n
			end
			local skip24 = false
			local now = os.clock()

			if not v10 and state.cachedGuildView and not (now - state.lastGuildViewAt >= 15) then
				skip24 = true
			end

			if not skip24 then
				local ok, cachedGuildView = pcall(Guild.InvokeServer, Guild, "view")

				if ok and type(cachedGuildView) == "table" and cachedGuildView.ok then
					state.cachedGuildView = cachedGuildView
					state.lastGuildViewAt = now
				end
			end

			local cachedGuildView = state.cachedGuildView
			if type(cachedGuildView) ~= "table" then
				return n
			end

			if tbl7["Guild Check-In"] and not cachedGuildView.checked then
				local ok, result = pcall(Guild.InvokeServer, Guild, "checkin")

				if ok and type(result) == "table" and result.ok then
					cachedGuildView.checked = true
					n += 1
				end
			end

			local guild = cachedGuildView.guild
			if type(guild) ~= "table" then
				return n
			end

			if tbl7["Guild Quests"] and guild.quests then
				local kind = type(guild.quests.list)

				if kind == "table" then
					for _, item in ipairs(guild.quests.list) do
						if item.got then
							continue
						end
						local n2 = tonumber(item.have) or 0
						local num = tonumber(item.goal)

						if num then
							if not (num <= n2) then
								continue
							end
						elseif not (n2 >= math.huge) then
							continue
						end

						local ok, result = pcall(Guild.InvokeServer, Guild, "quest", item.id)

						if ok and type(result) == "table" and result.ok then
							item.got = true
							n += 1
						end
					end
				end
			end

			if tbl7["Guild Milestones"] then
				local kind = type(guild.milestones)

				if kind == "table" then
					for _, milestone in ipairs(guild.milestones) do
						if milestone.got then
							continue
						end
						local n2 = tonumber(milestone.have) or 0
						local num = tonumber(milestone.goal)

						if num then
							if not (num <= n2) then
								continue
							end
						elseif not (n2 >= math.huge) then
							continue
						end

						local ok, result = pcall(Guild.InvokeServer, Guild, "milestone", milestone.id)

						if ok and type(result) == "table" and result.ok then
							milestone.got = true
							n += 1
						end
					end
				end
			end

			if tbl7["Guild Chest"] and guild.chest and guild.chest.claim then
				local ok, result = pcall(Guild.InvokeServer, Guild, "claim")

				if ok and type(result) == "table" and result.ok then
					guild.chest.claim = false
					n += 1
				end
			end

			if not (tbl7["Guild Boss Loot"]) then
				return n
			end

			if not (guild.boss and guild.boss.claim) then
				return n
			end
			local ok, result = pcall(Guild.InvokeServer, Guild, "bossclaim")
			if not (ok and type(result) == "table" and result.ok) then
				return n
			end
			local boss = guild.boss
			boss.claim = false
			return n + 1
		end

		fn23 = function()
			local tavern = tbl.Tavern
			local defs = tbl.Defs
			local Tavern = fn6("Tavern")
			local v10 = fn13()
			if not (tavern and defs) then
				return 0
			end

			if not (Tavern) then
				return 0
			end

			if not (v10) then
				return 0
			end
			local skip = false
			local v11 = fn17()
			local run

			if type(v10.tav) == "table" and type(v10.tav.run) == "table" then
				run = v10.tav.run

				if run then
					skip = true
				end
			end

			if not skip then
				run = {}
			end

			local tbl6 = {}
			local tbl7 = {}

			for _, value in pairs(run) do
				if type(value) == "table" then
					if value.idx then
						tbl7[value.idx] = true
					end

					local skip2 = false
					local num = tonumber(value.endAt)

					if num then
						if num <= v11 then
							skip2 = true
						end
					elseif v11 >= math.huge then
						skip2 = true
					end

					if skip2 then
						pcall(Tavern.InvokeServer, Tavern, "collect", value.idx)
					else
						local v12 = ipairs
						local team = value.team or {}

						for _, value2 in v12(team) do
							tbl6[value2] = true
						end
					end
				end
			end

			local v12 = fn13() or v10
			local v13, v14, v15, v16 = fn2(tavern.Today, v12)
			if not (v13) then
				return 0
			end
			local v17, v18 = fn2(tavern.Board, v14, v15)
			if not (v17) then
				return 0
			end

			if type(v18) ~= "table" then
				return 0
			end
			local tbl8 = {}

			if type(v16) == "table" then
				for k, value in pairs(v16) do
					if value then
						tbl8[k] = true
					end
				end
			end

			local skip3 = false
			local v19, v20 = fn2(tavern.SlotCount, v12)
			local num

			if v19 then
				num = tonumber(v20)

				if num then
					skip3 = true
				end
			end

			if not skip3 then
				num = tavern.Slots or 3
			end

			local skip4 = false
			local v21 = pairs
			local run2

			if type(v12.tav) == "table" and type(v12.tav.run) == "table" then
				run2 = v12.tav.run

				if run2 then
					skip4 = true
				end
			end

			if not skip4 then
				run2 = {}
			end

			local count = 0

			for _ in v21(run2) do
				count += 1
			end

			if num <= count then
				return 0
			end
			local tbl9 = {}
			local v22 = ipairs
			local tavernRewardTypes = config.tavernRewardTypes or {}

			for _, tavernRewardType in v22(tavernRewardTypes) do
				tbl9[tavernRewardType] = true
			end

			local list2 = {}
			local v23 = pairs
			local owned = v12.owned or {}

			for k in v23(owned) do
				if not (tbl6[k] or not (defs.Chars and defs.Chars[k])) then
					table.insert(list2, k)
				end
			end

			local function fn32(key, key2)
				local rarity

				if defs.Chars[key] then
					rarity = defs.Chars[key].rarity or 1
				else
					rarity = 1
				end

				local rarity2

				if defs.Chars[key2] then
					rarity2 = defs.Chars[key2].rarity or 1
				else
					rarity2 = 1
				end

				local n = tonumber(v12.owned[key]) or 0
				local n2 = tonumber(v12.owned[key2]) or 0
				if n == n2 then
					return rarity > rarity2
				end
				return n > n2
			end

			table.sort(list2, fn32)
			local v24 = table.clone(v18)

			local function fn33(arg, arg2)
				local n

				if tbl9[arg.rk] then
					n = 1
				else
					n = 0
				end

				local n2

				if tbl9[arg2.rk] then
					n2 = 1
				else
					n2 = 0
				end

				if n == n2 then
					return (arg.hours or 1) < (arg2.hours or 1)
				end
				return n > n2
			end

			table.sort(v24, fn33)
			local count2 = 0
			local flag = false

			for _, item in ipairs(v24) do
				if num <= count then
					break
				end
				local skip6 = false
				local skip5 = false
				local v25 = tbl7[item.idx]
				local flag2 = not v25

				if not (v25) then
					flag2 = not tbl8[item.idx]
				end

				if not flag2 then
					skip5 = true
				end

				if not skip5 then
					flag2 = next(tbl9) == nil

					if not flag2 then
						if not (tbl9[item.rk]) then
							continue
						end
						skip6 = true
					end
				end

				if not skip6 and not flag2 then
					continue
				end
				local n = tonumber(item.size) or 2
				local list3 = {}

				for _, item2 in ipairs(list2) do
					if not tbl6[item2] then
						table.insert(list3, item2)
					end
				end

				if n <= #list3 then
					local n2 = #list3
					local n3 = math.min(n2, 16)
					local v26 = nil
					local n4 = -1
					local count3 = 0

					n2 = function(arg, arg2, list4)
						if not (count3 > 180) then
							if #list4 == n then
								count3 += 1
								local v27, v28 = fn2(tavern.Met, v12, item, list4)

								if v27 and type(v28) == "table" and v28.all then
									local n5 = (v28.mult or 1) * 100
									local n6

									if v28.bonus then
										n6 = 60
									else
										n6 = 0
									end

									local n7 = n5 + n6

									if n4 < n7 then
										n4 = n7
										v26 = table.clone(list4)
										return 427900544
									end
								end
							else
								for i = arg, n3 do
									table.insert(list4, list3[i])
									local v27 = n2(i + 1, arg2, list4)
									table.remove(list4)
									if n4 >= 160 then
										break
									end

									if count3 > 180 then
										break
									end
								end
							end
						end

						return 427900544
					end

					n2(1, 521199499, {})

					if v26 then
						local ok, result = pcall(Tavern.InvokeServer, Tavern, "send", item.idx, v26)

						if ok and type(result) == "table" and result.ok then
							count2 += 1
							count += 1

							for _, item2 in ipairs(v26) do
								tbl6[item2] = true
							end

							flag = true
						end
					end
				end
			end

			if config.tavernFreeReroll and not (flag or not (count < num)) then
				local n = tonumber(v15) or 0
				local freeRerolls = tavern.FreeRerolls

				if freeRerolls then
					if n < freeRerolls then
						pcall(Tavern.InvokeServer, Tavern, "reroll")
					end
				elseif n < 1 then
					pcall(Tavern.InvokeServer, Tavern, "reroll")
				end
			end

			return count2
		end

		fn24 = function()
			local ramen = tbl.Ramen
			local Ramen = fn6("Ramen")
			local v10 = fn13()

			if ramen and Ramen and v10 then
				local flag = false
				local v11, v12 = fn2(ramen.Meal, v10)
				local id = object.MealNameToId[config.ramenMeal]

				local function fn32(id2)
					local v13, v14 = fn2(ramen.Food, v10, id2)
					if v13 then
						return (tonumber(v14) or 0) >= 1
					end
					return v13
				end

				local function fn33(id2, arg)
					local v13, v14 = fn2(ramen.MaxCook, v10, id2)

					if v13 then
						local num = tonumber(v14)

						if num and num >= 1 then
							local n = math.min(v14, arg or 1)
							local ok, result = pcall(Ramen.InvokeServer, Ramen, "cook", id2, n)
							if ok and type(result) == "table" and result.ok then
								flag = true
								return true
							end
						end
					end

					return false
				end

				if not id then
					local meals = ramen.Meals or {}

					for i = #meals, 1, -1 do
						local v13 = ramen.Meals[i]
						if fn32(v13.id) then
							id = v13.id
							break
						end
					end

					if not id then
						local meals2 = ramen.Meals
						meals2 = meals2 or {}

						for i = #meals2, 1, -1 do
							local v13 = ramen.Meals[i]
							local v14, v15 = fn2(ramen.MaxCook, v10, v13.id)
							if v14 and ((tonumber(v15) or 0) >= 1) then
								id = v13.id
								break
							end
						end
					end
				end

				if id then
					if config.autoCookExtra then
						fn33(id, 5)
					elseif not fn32(id) then
						fn33(id, 1)
					end

					local ok, result

					if not (v11) then
						v10 = fn13() or v10

						if fn32(id) then
							ok, result = pcall(Ramen.InvokeServer, Ramen, "eat", id, false)
							if ok and type(result) == "table" and result.ok then
								flag = true
								return flag
							end
						end
					elseif not v12 then
						local v13 = fn13()
						v10 = v13 or v10

						if fn32(id) then
							ok, result = pcall(Ramen.InvokeServer, Ramen, "eat", id, false)
							if ok and type(result) == "table" and result.ok then
								flag = true
								return flag
							end
						end
					end
				end

				return flag
			end

			return false
		end

		local function fn32(...)
		end

		local Battle = fn5("Battle")

		if Battle then
			fn10(Battle.OnClientEvent, function(arg, arg2)
				local v10 = arg
				local v11 = arg2

				if state.alive then
					if v10 ~= "dgturn" then
						if v10 == "dgchoice" then
							fn30(v11)
						elseif v10 == "state" then
							state.activeMode = fn18()
						else
							if v10 == "storyend" and config.autoStory and config.coordinatorOn then
								task.delay(1, function()
									if state.alive and config.autoStory then
										if config.coordinatorOn then
											local Story = fn6("Story")

											if Story then
												if config.autoWorldBoss and tbl.WorldBoss then
													local v12, v13 = fn2(tbl.WorldBoss.Up, fn17())
													local v14, v15 = fn2(tbl.WorldBoss.Epoch, fn17())
													if v12 and v13 and v14 and state.wbDeadEpoch ~= v15 then
														pcall(Story.InvokeServer, Story, "leave")
														return
													end
												end

												if config.autoBossRush then
													pcall(Story.InvokeServer, Story, "leave")
												elseif config.autoElemRush then
													pcall(Story.InvokeServer, Story, "leave")
												elseif config.autoRaid then
													pcall(Story.InvokeServer, Story, "leave")
												elseif config.storyStrategy == "Repeat Stage" then
													pcall(Story.InvokeServer, Story, "retry")
												else
													pcall(Story.InvokeServer, Story, "next")
												end

												return
											end
										end

										return
									end
								end)

								return
							end

							if v10 == "rushend" then
								local v12 = config

								if v12.autoBossRush and config.coordinatorOn then
									task.delay(1, function()
										if state.alive then
											local Rush = fn6("Rush")
											if Rush then
												pcall(Rush.InvokeServer, Rush, "leave")
												return
											end
										end
									end)

									return
								end
							end

							if not (v10 ~= "erushend" or not (config.autoElemRush and config.coordinatorOn)) then
								local function fn33()
									if state.alive then
										local Elem = fn6("Elem")
										if Elem then
											pcall(Elem.InvokeServer, Elem, "leave")
											return
										end
									end
								end

								task.delay(1, fn33)
							elseif not (v10 ~= "raidend" or not (config.autoRaid and config.coordinatorOn)) then
								task.delay(1, function()
									if state.alive then
										local Raid = fn6("Raid")
										if Raid then
											pcall(Raid.InvokeServer, Raid, "leave")
											return
										end
									end
								end)
							elseif v10 ~= "dgend" then
								if v10 == "rvoffer" and config.autoRevive then
									local Revive = fn6("Revive")

									if Revive then
										local function fn33()
											if state.alive then
												local v12 = fn13()

												if config.reviveAction == "Token -> Again" and v12 then
													local num = tonumber(v12.reviveTokens)
													if num and num > 0 then
														pcall(Revive.InvokeServer, Revive, "token")
														return
													end
												end

												if config.reviveAction ~= "Give Up" then
													pcall(Revive.InvokeServer, Revive, "again")
													return
												end
												pcall(Revive.InvokeServer, Revive, "giveup")
											end
										end

										task.delay(0.25, fn33)
									end

									return
								end

								if v10 == "secret" then
									local v12 = config

									if v12.secretBossMode ~= "Ask (Default)" then
										local Secret = fn6("Secret")

										if Secret then
											local function fn33()
												if state.alive then
													if config.secretBossMode ~= "Auto Fight" then
														if config.secretBossMode == "Ignore" then
															pcall(Secret.InvokeServer, Secret, "ignore")
														end

														return
													end

													pcall(Secret.InvokeServer, Secret, "fight")
												end
											end

											task.delay(0.2, fn33)
										end

										return
									end
								end

								if v10 == "worldboss" and type(v11) == "table" and v11.dead then
									local worldBoss = tbl.WorldBoss

									if worldBoss and type(worldBoss.Epoch) == "function" then
										local v12, wbDeadEpoch = fn2(worldBoss.Epoch, fn17())
										if v12 then
											state.wbDeadEpoch = wbDeadEpoch
											return
										end
									end
								end
							elseif config.autoDungeon then
								local Dungeon = fn6("Dungeon")

								if Dungeon then
									local function fn33()
										if state.alive then
											pcall(Dungeon.InvokeServer, Dungeon, "leave")
										end
									end

									task.delay(0.5, fn33)
								end

								return
							end
						end

						return
					end

					fn29(v11)
				end
			end)
		end

		local DungeonParty = fn5("DungeonParty")

		if DungeonParty then
			fn10(DungeonParty.OnClientEvent, function(arg)
				fn31(arg)
			end)
		end

		local function fn33()
			if state.alive then
				state.frames = state.frames + 1
			end
		end

		fn10(RunService.RenderStepped, fn33)

		fn10(RunService.Heartbeat, function()
			if state.alive and next(state.uiQueue) then
				local uiQueue = state.uiQueue
				state.uiQueue = {}

				for _, value in next, uiQueue, nil do
					pcall(value)
				end

				return
			end
		end)

		local VirtualUser = game:GetService("VirtualUser")

		fn10(localPlayer.Idled, function()
			if state.alive and config.antiAfk then
				pcall(function()
					VirtualUser:CaptureController()
					VirtualUser:ClickButton2(Vector2.new())
				end)
			end
		end)

		if type(hookmetamethod) == "function" and type(getnamecallmethod) == "function" then
			local Afk = fn5("Afk")

			genv.__VxezeAPLAfkShouldBlock = function(arg, arg2)
				local alive = state.alive

				if alive then
					alive = config.antiAfk

					if alive then
						alive = config.blockAfkRejoin

						if alive then
							alive = arg == Afk
							if alive then
								return arg2 == "FireServer"
							end
						end
					end
				end

				return alive
			end

			if not genv.__VxezeAPLNamecallHooked then
				genv.__VxezeAPLNamecallHooked = true
				local v10 = nil

				v10 = hookmetamethod(game, "__namecall", function(namecall, ...)
					local vxezeAPLAfkShouldBlock = genv.__VxezeAPLAfkShouldBlock
					if type(vxezeAPLAfkShouldBlock) == "function" and vxezeAPLAfkShouldBlock(namecall, getnamecallmethod()) then
						return nil
					end
					return v10(namecall, ...)
				end)
			end

			state.hookApplied = true
		end

		task.spawn(function()
			while state.alive and genv.VxezeAPLToken == vxezeAPLToken do
				local now = os.clock()

				if config.autoBattleSpeed then
					local v10 = fn13()
					local n = 2

					if v10 and tbl.Defs and type(tbl.Defs.MaxSpeed) == "function" then
						local v11, v12 = fn2(tbl.Defs.MaxSpeed, v10)

						if v11 and tonumber(v12) then
							n = v12
						end
					end

					local n2

					if config.battleSpeed == "3x" then
						n2 = 3
					elseif config.battleSpeed == "2x" then
						n2 = 2
					else
						n2 = 1
					end

					local speed = math.clamp(n2, 1, n)

					if state.lastSynced.speed ~= speed and v10 and v10.speed ~= speed then
						state.lastSynced.speed = speed
						v10.speed = speed
						fn20("speed", speed)
					end
				end

				if config.smartTarget then
					local v10 = fn27()
					local field = tbl.Field

					if v10 and field and field.focus ~= v10.id and (now - (state.lastTargets[v10.id] or 0) >= 0.45) then
						state.lastTargets[v10.id] = now
						local Target = fn5("Target")

						if Target then
							Target:FireServer(v10.id)
						end
					end
				end

				if config.autoSpecialManual and now - state.lastSpecialAt >= 0.4 then
					local v10 = fn13()
					local field = tbl.Field

					if v10 and v10.auto == false and field and type(field.views) == "table" then
						local saveUltForBoss = config.saveUltForBoss
						local flag = not saveUltForBoss
						local Special, num

						if saveUltForBoss then
							if fn28() then
								Special = fn5("Special")

								if Special then
									for k, view in pairs(field.views) do
										if type(view) == "table" and view.side == "team" and view.alive then
											num = tonumber(view.energy)

											if num and num >= 100 then
												state.lastSpecialAt = now
												Special:FireServer(k)
												break
											end
										end
									end
								end
							end
						elseif flag then
							Special = fn5("Special")

							if Special then
								for k, view in pairs(field.views) do
									if type(view) == "table" and view.side == "team" and view.alive then
										num = tonumber(view.energy)

										if num and num >= 100 then
											state.lastSpecialAt = now
											Special:FireServer(k)
											break
										end
									end
								end
							end
						end
					end
				end

				if config.autoGearAbility and now - state.lastGearAt >= 0.65 then
					local field = tbl.Field
					local GearAbility = fn5("GearAbility")

					if GearAbility and field and type(field.views) == "table" then
						for k, view in pairs(field.views) do
							if type(view) == "table" and view.side == "team" and view.alive and type(view.gr) == "table" then
								for k2, value in pairs(view.gr) do
									if value == true then
										state.lastGearAt = now
										GearAbility:FireServer(k, k2)
										break
									end
								end
							end
						end
					end
				end

				if config.antiAfk and now - state.lastAntiAfkInput >= 90 then
					state.lastAntiAfkInput = now

					local function fn34()
						local VirtualInputManager = game:GetService("VirtualInputManager")
						VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.RightShift, false, game)
						task.wait(0.03)
						VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.RightShift, false, game)
					end

					pcall(fn34)
				end

				task.wait(0.25)
			end
		end)

		local function fn34()
			local v10 = fn18()

			if v10 == "Story" then
				local Story = fn6("Story")

				if Story then
					pcall(Story.InvokeServer, Story, "leave")
				end

				return true
			end

			if v10 ~= "Raid" then
				if v10 == "Infinite" then
					return true
				end
				return false
			end

			local Raid = fn6("Raid")

			if Raid then
				pcall(Raid.InvokeServer, Raid, "leave")
			end

			return true
		end

		task.spawn(function()
			local flag, id, str2

			while true do
				if not (state.alive and genv.VxezeAPLToken == vxezeAPLToken) then
					return
				end
				local skip9 = false
				local now = os.clock()
				local activeMode = fn18()
				state.activeMode = activeMode

				if config.coordinatorOn and now - state.lastModeSwitchAt >= 1.5 then
					local v10 = fn13()
					local v11 = fn17()
					local worldBoss = tbl.WorldBoss
					local v12 = ipairs
					local modePriority = config.modePriority or {}

					for _, value2 in v12(modePriority) do
						if not (state.alive) then
							break
						end

						if value2 == "World Boss" and config.autoWorldBoss and worldBoss and activeMode ~= "World Boss" then
							local v13, v14 = fn2(worldBoss.Up, v11)
							local v15, v16 = fn2(worldBoss.Epoch, v11)

							if v13 and v14 and v15 and state.wbDeadEpoch ~= v16 and state.wbEnteredEpoch ~= v16 then
								local WorldBoss = fn6("WorldBoss")

								if WorldBoss then
									local ok, result = pcall(WorldBoss.InvokeServer, WorldBoss, "view")

									if ok and type(result) == "table" and result.dead then
										state.wbDeadEpoch = v16
									elseif fn34() then
										local ok2, result2 = pcall(WorldBoss.InvokeServer, WorldBoss, "fight")

										if ok2 and type(result2) == "table" and result2.ok then
											state.wbEnteredEpoch = v16
											state.lastModeSwitchAt = now
											state.statusText = fn4("Fighting World Boss", "Đang đánh Boss Thế giới")
											break
										end
									end
								end
							end
						elseif value2 == "Elem Rush" and config.autoElemRush and activeMode == "Infinite" and now >= state.elemNoTeamUntil then
							local elemRush = tbl.ElemRush
							local elements = tbl.Elements
							local pets = tbl.Pets

							if elemRush and elements and v10 then
								local v13 = ipairs
								local list2 = elemRush.List or {}
								local flag2 = false

								for _, value in v13(list2) do
									local skip5 = false
									local skip4 = false
									local skip3 = false
									local skip2 = false
									local skip = false
									local v14, v15 = fn2(elemRush.WinsLeft, v10, value, v10.day)
									local num

									if pets then
										num = fn2(pets.Eggs, v10, "ekey")

										if num then
											num = tonumber(v10.elemKeys)

											if not num then
												num = 0
												skip = true
											end
										end
									else
										num = pets
									end

									if not skip and not num then
										num = tonumber(v10.elemKeys)

										if not num then
											num = 0

											if v14 then
												skip2 = true
											else
												skip3 = true
											end
										end
									end

									if not skip3 and not skip2 and not v14 then
										skip3 = true
									end

									if not skip3 then
										flag = (tonumber(v15) or 0) > 0

										if flag then
											skip4 = true
										end
									end

									if not skip4 then
										flag = config.useElemKeys

										if flag then
											if not (num > 0) then
												continue
											end
											skip5 = true
										end
									end

									if not skip5 and not flag then
										continue
									end
									local skip6 = false
									local v16, v17 = fn2(elemRush.TeamOf, v10, value)
									local teamOk = elemRush.TeamOk

									if v16 and v17 then
										skip6 = true
									end

									if not skip6 then
										v17 = nil
									end

									local v18, v19 = fn2(teamOk, v10, value, elements, v17)

									if v18 and v19 then
										local Elem = fn6("Elem")

										if Elem then
											local ok, result = pcall(Elem.InvokeServer, Elem, "start", value)

											if ok and type(result) == "table" and result.ok then
												state.lastModeSwitchAt = now
												state.statusText = fn4("Elem Rush: ", "Elem Rush: ") .. tostring(value)
												flag2 = true
												break
											end
										end
									end
								end

								if flag2 then
									break
								end
								state.elemNoTeamUntil = now + 25
							end
						elseif value2 == "Boss Rush" and config.autoBossRush and activeMode == "Infinite" then
							local bossRush = tbl.BossRush

							if bossRush and not (bossRush.Locked or not v10) then
								local v13, v14 = fn2(bossRush.RestLeft, v10.rushClearAt, fn16())

								if v13 then
									local num = tonumber(v14)

									if num and num <= 0 then
										local skip7 = false

										if bossRush.Rushes and bossRush.Rushes[1] then
											id = bossRush.Rushes[1].id

											if id then
												skip7 = true
											end
										end

										if not skip7 then
											id = "bijuu"
										end

										local Rush = fn6("Rush")

										if Rush then
											local ok, result = pcall(Rush.InvokeServer, Rush, "start", id)

											if ok and type(result) == "table" and result.ok then
												state.lastModeSwitchAt = now
												state.statusText = fn4("Running Boss Rush", "Đang chạy Boss Rush")
												break
											end
										end
									end
								end
							end
						elseif value2 == "Raid" and config.autoRaid and activeMode == "Infinite" and now >= state.raidFailedUntil then
							local raid = tbl.Raid
							local Raid = fn6("Raid")

							if raid and Raid then
								local n

								if config.raidDiff == "Abyss" then
									n = 3
								elseif config.raidDiff == "Nightmare" then
									n = 2
								else
									n = 1
								end

								local ok, result = pcall(Raid.InvokeServer, Raid, "create", n, raid.BossKey)

								if not (ok) then
									state.raidFailedUntil = now + 30
								elseif type(result) ~= "table" then
									state.raidFailedUntil = now + 30
								elseif result.ok then
									task.wait(0.2)
									local ok2, result2 = pcall(Raid.InvokeServer, Raid, "start")

									if ok2 and type(result2) == "table" and result2.ok then
										state.lastModeSwitchAt = now
										state.statusText = fn4("Running Raid: ", "Đang chạy Raid: ") .. config.raidDiff
										break
									end
								else
									state.raidFailedUntil = now + 30
								end
							end
						elseif value2 == "Dungeon" and config.autoDungeon and activeMode == "Infinite" and now >= state.dungeonLockedUntil then
							local Dungeon = fn6("Dungeon")

							if Dungeon then
								local ok, result = pcall(Dungeon.InvokeServer, Dungeon, "solo")

								if ok and type(result) == "table" and result.ok then
									state.lastModeSwitchAt = now
									state.statusText = fn4("In Dungeon", "Đang đi Hầm ngục")

									if result.party then
										fn31(result.party)
									end

									break
								end

								local skip8 = false

								if type(result) == "table" then
									str2 = tostring(result.msg or ""):lower()

									if str2 then
										skip8 = true
									end
								end

								if not skip8 then
									str2 = ""
								end

								if str2:find("coming soon", 1, true) then
									state.dungeonLockedUntil = now + 300
									fn12("Dungeon", fn4("Dungeon is currently Coming Soon on this server; coordinator skipped it.", "Dungeon đang khóa (Coming Soon) trên server này; đã tự bỏ qua."), "warn", 5)
								else
									state.dungeonLockedUntil = now + 20
								end
							end
						elseif value2 == "Story" and config.autoStory and activeMode == "Infinite" and state.storyLockedUntil <= now then
							local story = tbl.Story
							local Story = fn6("Story")

							if story and Story and v10 then
								local n

								if config.storyDiff == "Abyss" then
									n = 4
								elseif config.storyDiff == "Nightmare" then
									n = 3
								elseif config.storyDiff == "Hard" then
									n = 2
								else
									n = 1
								end

								local v13, v14 = fn2(story.DiffUnlocked, v10, n)

								if not (v13) then
									state.storyLockedUntil = now + 30
								elseif v14 then
									local value = select(2, fn2(story.Prog, v10, n))
									local n2

									if config.storyStrategy == "Push Highest" then
										local v15, v16 = fn2(story.Next, value)
										n2 = 1

										if v15 and tonumber(v16) then
											n2 = v16
										end
									else
										n2 = ((object.ChapterNameToIdx[config.storyChapter] or 1) - 1) * (story.PerChapter or 5) + math.clamp(config.storyStage, 1, 5)
									end

									local v15, v16 = fn2(story.Unlocked, value, n2)

									if not (v15) then
										state.storyLockedUntil = now + 15
									elseif v16 then
										local ok, result = pcall(Story.InvokeServer, Story, "start", n2, n)

										if ok and type(result) == "table" then
											if result.ok then
												state.lastModeSwitchAt = now
												state.statusText = fn4("Story Stage ", "Story ải ") .. tostring(n2)
												break
											end

											state.storyLockedUntil = now + 10
										else
											state.storyLockedUntil = now + 10
										end
									else
										state.storyLockedUntil = now + 15
									end
								else
									state.storyLockedUntil = now + 30
								end
							end
						end
					end

					if config.autoArena and activeMode == "Infinite" and state.arenaClosedUntil <= now then
						local arena = tbl.Arena
						local Arena = fn6("Arena")

						if arena and arena.Closed then
							state.arenaClosedUntil = now + 120
						elseif Arena then
							local ok, result = pcall(Arena.InvokeServer, Arena, "find")

							if ok and type(result) == "table" and result.ok and ((tonumber(result.left) or 0) > 0 and type(result.opps) == "table") then
								if #result.opps > 0 then
									local function fn35(arg, arg2)
										local n = tonumber(arg.power or arg.rating) or 0
										local v13 = tonumber
										return n < (v13(arg2.power or arg2.rating) or 0)
									end

									table.sort(result.opps, fn35)
									local v13 = result.opps[1]

									if v13 and v13.userId then
										pcall(Arena.InvokeServer, Arena, "fight", v13.userId)
										state.lastModeSwitchAt = now
									end
								else
									state.arenaClosedUntil = now + 60
								end

								skip9 = true
							end

							if not skip9 then
								state.arenaClosedUntil = now + 60
							end
						end
					end
				end

				if not config.coordinatorOn then
					state.statusText = fn4("Mode: ", "Chế độ: ") .. activeMode
				end

				task.wait(1)
			end
		end)

		task.spawn(function()
			while state.alive and genv.VxezeAPLToken == vxezeAPLToken do
				local now = os.clock()
				local v10 = fn13()

				if v10 then
					if not state.startGems then
						state.startGems = tonumber(v10.gems) or 0
					end

					if now - state.lastPassiveRun >= 4 then
						state.lastPassiveRun = now

						if config.autoClaimDaily or config.autoClaimQuests or config.autoClaimQuestBonus or config.autoClaimAchievements then
							pcall(fn22, false)
						elseif config.autoClaimIndex then
							pcall(fn22, false)
						elseif config.autoClaimOffline then
							pcall(fn22, false)
						elseif config.autoClaimGuild then
							pcall(fn22, false)
						end

						if config.autoTavern then
							pcall(fn23)
						end

						if config.autoRamen then
							pcall(fn24)
						elseif config.autoCookExtra then
							pcall(fn24)
						end

						pcall(fn32, v10)
					end

					state.activeMode = fn18()
					local n = tonumber(v10.gems) or 0
					local n2 = math.max(1, now - state.startedAt)
					local n3 = math.floor((n - (state.startGems or n)) / n2 * 3600)
					local str2 = string.format("%d / %d", tonumber(v10.wave) or 0, tonumber(v10.best) or 0)
					local str3 = "--"

					if tbl.WorldBoss then
						local v11 = fn17()
						local v12, v13 = fn2(tbl.WorldBoss.Up, v11)
						local v14, n4

						if not (v12) then
							v14, n4 = fn2(tbl.WorldBoss.NextIn, v11)

							if not (v14) then
								n4 = 0
							elseif not (n4) then
								n4 = 0
							end

							str3 = fn15(n4)
						elseif v13 then
							local v15, n5 = fn2(tbl.WorldBoss.LeavesIn, v11)
							local live = fn4("LIVE ", "ĐANG MỞ ")

							if v15 then
								n5 = n5 or 0
							else
								n5 = 0
							end

							str3 = live .. fn15(n5)
						else
							v14, n4 = fn2(tbl.WorldBoss.NextIn, v11)

							if not (v14) then
								n4 = 0
							elseif not (n4) then
								n4 = 0
							end

							str3 = fn15(n4)
						end
					end

					local None = fn4("None", "Không")

					if tbl.Ramen and type(tbl.Ramen.Meal) == "function" then
						local v11, v12, v13 = fn2(tbl.Ramen.Meal, v10)

						if v11 and v12 then
							None = string.format("%s (%s)", tostring(v12.name), fn15(v13 or 0))
						end
					end

					local str4 = "0"
					local v11 = type

					if v11(v10.tav) == "table" and type(v10.tav.run) == "table" then
						local count = 0

						for _ in pairs(v10.tav.run) do
							count += 1
						end

						str4 = tostring(count)
					end

					local str5 = string.format("K:%d WB:%d E:%d", tonumber(v10.elemKeys) or 0, tonumber(v10.wbBags) or 0, (tonumber(v10.petEggs) or 0) + (tonumber(v10.beastEggs) or 0))

					local function fn35()
						if tbl3.Session then
							tbl3.Session:Set("Gems", fn14(n))
							local session = tbl3.Session
							local v12 = session
							local set = session.Set
							local str6

							if n3 >= 0 then
								str6 = "+"
							else
								str6 = ""
							end

							set(v12, "Gems / hr", str6 .. fn14(n3) .. "/h")
							tbl3.Session:Set("Wave / Best", str2)
							tbl3.Session:Set("Active Mode", state.activeMode)
							tbl3.Session:Set("World Boss", str3)
							tbl3.Session:Set("Keys & Bags", str5)
							tbl3.Session:Set("Ramen Buff", None)
							tbl3.Session:Set("Tavern", str4)
							tbl3.Session:Set("Session time", fn15(n2))
						end

						local v12 = fn27()
						local v13

						if v12 then
							local format = string.format
							local str6

							if v12.boss then
								str6 = "BOSS"
							else
								str6 = "Mob"
							end

							v13 = format("%s (%s HP)", str6, fn14(v12.hp))
						else
							v13 = fn4("Waiting...", "Đang chờ...")
						end

						if tbl3.CombatStats then
							tbl3.CombatStats:Set("Mode", state.activeMode)
							tbl3.CombatStats:Set("Wave / Best", str2)
							tbl3.CombatStats:Set("Target", v13)
							tbl3.CombatStats:Set("World Boss", str3)
						end

						if tbl3.CombatStatus then
							local format = string.format
							local activeMode = state.activeMode
							tbl3.CombatStatus:Set(fn4(string.format("Mode: %s | Wave: %s | Target: %s | WB: %s", state.activeMode, str2, v13, str3), format("Chế độ: %s | Ải: %s | Mục tiêu: %s | WB: %s", activeMode, str2, v13, str3)))
						end

						if state.blackoutLbl and state.blackoutGui then
							local v14 = state

							if v14.blackoutGui.Enabled then
								local blackoutLbl = state.blackoutLbl
								local format = string.format
								local activeMode = state.activeMode
								local v15 = fn14(n)
								local v16 = fn14(n3)

								blackoutLbl.Text = format([[VXEZE HUB ULTRA AFK
Mode: %s  |  Wave: %s
Gems: %s (%s/h)  |  World Boss: %s
Ramen: %s]], activeMode, str2, v15, v16, str3, None)
							end
						end
					end

					fn11("dash", fn35)
				end

				state.frames = 0
				task.wait(1)
			end
		end)

		local function destroy2()
			if state.alive then
				state.alive = false

				for _, conn in ipairs(state.conns) do
					pcall(conn.Disconnect, conn)
				end

				table.clear(state.conns)

				for _, item in ipairs(state.cleanup) do
					pcall(item)
				end

				table.clear(state.cleanup)
				pcall(str, false)

				if state.blackoutGui then
					local v10 = pcall
					local destroy = state.blackoutGui.Destroy
					local blackoutGui = state.blackoutGui
					v10(destroy, blackoutGui)
					state.blackoutGui = nil
				end

				pcall(vxezeHubWindow.Destroy, vxezeHubWindow)

				if genv.VxezeAPL and genv.VxezeAPL.Token == vxezeAPLToken then
					genv.__VxezeAPLAfkShouldBlock = nil
					genv.VxezeAPL = nil
					return
				end
			end
		end

		genv.VxezeAPL = { Token = vxezeAPLToken, Destroy = destroy2, Config = config, State = state, Flags = flags, Window = vxezeHubWindow }
	end

	fn12("Vxeze Hub", fn4("Anime Pixel Legends loaded! Press LeftCtrl to toggle.", "Đã tải Anime Pixel Legends! Nhấn LeftCtrl để bật/tắt."), "ok", 4)
	return
end

fn()

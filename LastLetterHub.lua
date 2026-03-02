-- Last Letter Hub
-- Inject via: loadstring(game:HttpGet("YOUR_RAW_URL"))()

local AllWords = {
    "abide","abort","above","abuse","abyss","acid","acorn","acre","act","acute","adapt","adept","adore","adult","after","again","agate","age","agent","agony","ahead","aid","aim","air","akin","allay","allot","aloft","aloof","along","alter","amber","amble","amend","among","ample","amuse","angel","angle","angry","ankle","annex","antic","anvil","apex","apple","apron","arbor","arch","ardor","area","argue","arise","army","aroma","arose","arrow","art","aside","ask","atlas","atone","attic","audit","avail","avert","avoid","award","aware","axe","azure","ace","ale",
    "abrupt","absent","absorb","abound","ablaze","aboard","abolish","access","accent","ache","achieve","acclaim","accrue","accuse","across","action","active","actor","adapt","adhere","adjust","admire","admit","adopt","adrift","advance","advent","advice","advise","afford","afloat","afraid","affirm","agree","agile","alarm","album","alert","align","alley","allow","allure","almost","alone","alpine","altar","always","amaze","ambush","anchor","ancient","anger","anguish","annoy","answer","antler","apart","appeal","appear","apply","arcade","armor","arrest","arrive","ascend","aspect","assail","asset","assist","assume","assure","attack","attend","attract","attain","avenge","avert","avid","await","awake","awful","awkward","awry",
    "bail","bake","ball","barn","base","bath","bead","beam","bean","beat","beef","bell","belt","bend","bike","bird","bite","bold","bone","book","bore","born","boss","bowl","buck","bulk","bull","burn","burst","blow","blue",
    "black","blade","blame","blast","blaze","bleed","blend","bless","blind","block","blood","bloom","blot","bluff","blunt","blurt","bliss",
    "brace","brave","brawl","bread","brew","brick","bride","brief","bright","bring","brisk","broke","brood","broth","brown","brush","brute","brand","braid","branch","breach","breed","breeze",
    "cake","call","calm","camp","card","care","cart","case","cash","cast","cave","cell","coin","cold","cool","copy","cord","core","corn","cost","cove","crew","crop","crow","cure","curl",
    "chain","chalk","chance","change","chase","check","cheek","cheer","chess","chest","chew","chief","child","chip","chop","chant","charm","chart","chasm","choir","chord","chuck","churn","cider","choke","choose","chore",
    "claim","class","clean","clear","click","cliff","climb","clip","clock","close","cloud","club","clue","clang","clank","clash","claw","clink","cloak","clown","clump",
    "crack","craft","crane","crash","crawl","creak","creed","crest","crisp","crook","cross","crowd","crown","crush","crypt","crave","crazy","cringe","crumble","cruel",
    "dance","dark","data","date","dawn","dead","deal","dear","deck","deep","deny","desk","dial","dice","diet","dirt","dish","disk","dive","dock","dome","done","door","dose","down","drum","duck","duel","dune","dusk","dust","dandy","daunt","dazzle","decay","delay","dense","depth","devil","dizzy","dodge","doubt",
    "draw","dream","dress","drift","drink","drive","drop","dread","drool","droop","drove","drown","drunk","drape","drawl","dragon","drastic","drench","drill","drizzle",
    "dwell","dwarf","dwindle",
    "each","earn","ease","east","edge","edit","epic","even","ever","evil","exam","exit","eager","early","ebony","eerie","elder","enemy","enjoy","enter","entry","envoy","erode","error","evade","event","exert",
    "elbow","elect","elite","elope","elate","elevate","embark","emblem","emerge","employ","empty","empower","embrace",
    "enact","endow","envy","equal","equip","erupt","essay","enchant","endure","energy","engage","engulf","ensure","entire","enrich","ensue","enrage","enroll",
    "exact","excel","exist","expel","extra","exceed","excite","exhaust","expand","expect","expose","extend","exile","exotic","explode","explore","export","express",
    "face","fact","fail","fair","fake","fall","fame","farm","fast","fate","fear","feed","feel","fell","felt","fend","file","fill","film","find","fire","fish","fist","foam","fold","folk","fond","foot","fork","form","fort","free","fuel","full","fund","fuse","fancy","feast","feral","fever","fiend",
    "flag","flame","flat","flaw","flee","flex","flip","flow","flash","flask","fleet","flesh","flint","flock","flood","floor","flour","fluid","fluke","flute","flare","flank","flair","floss","flung","flurry",
    "frail","frame","frank","fraud","freak","fresh","frisk","front","frost","froth","fruit","frown","frenzy","fragile","fracture",
    "gain","game","gate","gave","gaze","gear","gene","gift","girl","give","glad","glow","glue","goal","gone","good","gown","grab","gust","gauze","ghost","gland","grace","graze","greed","grief","grime","groan","grove","growl",
    "glare","gleam","glide","glint","gloat","gloom","gloss","glove","glaze","glitch","glimmer","glimpse","glitter",
    "grade","grain","grand","grant","grasp","grass","grave","great","green","grew","grid","grin","grip","grow","gruff","grunt","gravel","groom","gross","ground","group","grumble",
    "half","hall","halt","hand","hang","hard","harm","harp","hash","hate","have","heal","heap","heat","heel","held","helm","help","herb","herd","hero","hide","high","hill","hint","hole","home","hood","hook","hope","horn","host","hour","huge","hull","hunt","hush","haste","haven","haunt","harsh","hardy","hatch","hedge","hefty","hoard","honey","honor","hound",
    "idea","idle","inch","into","iron","item","icon","isle","itch","image","ideal","igloo","inner","input","irate","ivory",
    "impact","impair","impede","improve","impulse","imply","impose","import","immerse",
    "index","infect","inform","inject","insert","insist","intact","intend","invade","invite","ignite","ignore","incite","indulge","infuse","insane","inspire","intense","invent","invest","invoke",
    "jade","jail","jest","join","joke","jump","just","jab","jack","jar","jaw","jazz","jolt","jaguar","javelin","jealous","jester","jewel","jockey","jostle","jovial","joyful","jungle",
    "keen","keep","kick","kind","king","knew","know","kayak","kernel","kitten","kudos","karma","kindle",
    "knit","knob","knot","knack","knave","knife","knight","kneel","knoll","knuckle",
    "lake","lamp","land","lane","lark","last","late","lava","lawn","lead","leaf","lean","leap","left","lend","lens","lick","life","lift","like","lime","line","link","lion","list","live","load","loan","lock","loft","lone","long","look","loom","loop","lore","loss","loud","love","luck","lush","lance","laugh","layer","learn","light","lodge","lunar","lunge",
    "made","mail","main","make","mall","mane","mark","mask","mass","mast","mate","maze","meal","mean","meet","melt","mesh","mild","milk","mill","mind","mine","mint","mist","mock","mode","mole","mood","moon","more","most","move","muck","mule","must","magic","manor","maple","marsh","merit","metal","might","mirth","morph","mound","mount","mourn","muddy","murky","muscle",
    "nail","name","nest","next","nice","nine","node","none","noon","norm","nose","note","noun","null","numb","noble","night","nerve","naive","naval","negate","nimble","noise","nomad","notch","novel","nudge",
    "oath","obey","once","only","open","oval","oven","over","oak","odd","old","olive","onset","optic","orbit","order","outer","ocean","offer","often","omega","opera","organ",
    "object","observe","obtain","occupy","offend","oppose","optimal","opulent","outwit","outlaw","outrun","outrage","outcome","outpost","overwhelm","overcome","overlap","overthrow",
    "pace","pack","page","pain","pale","park","part","pass","past","path","peak","peer","pick","pile","pine","pipe","plan","play","plot","plow","plum","plus","poem","pole","pond","poor","port","pose","post","pour","prey","prod","pull","pump","pure","push","panel","panic","paper","paste","patch","pause","peach","pearl","phase","pilot","pinch","pivot","point","poise","pound","power","prank","pulse","punch","purge",
    "plank","plant","pluck","plume","plump","plain","plaid","plateau","plunge","plenty","pledge","plead",
    "press","price","pride","prime","prize","probe","proud","prune","prowl","prayer","preach","precise","prefer","prepare","present","prevent","prince","prison","problem","promise","protect","protest","provide","provoke","pursue",
    "phone","photo","phrase","phantom",
    "quad","quiz","quit","quite","queen","query","quick","quiet","quirk","quest","quill","quiver","quaint","quaff","qualm","quash","quell","quorum","quota","quote",
    "race","rack","rage","rain","ramp","rank","rare","rash","rate","read","real","reap","reel","rely","rent","rest","ride","ring","rise","risk","road","roam","roar","rock","role","roll","roof","room","root","rope","rose","ruin","rule","rush","rabid","rapid","reach","realm","rebel","reign","relax","relic","renew","repel","rescue","resist","reveal","revive","rigid","rival","rivet","rough","round","rouse","ruddy","rugged","rumble",
    "safe","sage","sail","sake","sale","salt","sand","sane","save","seal","seam","self","sell","send","side","sign","silk","silo","sing","sink","site","size","some","song","soul","span","spin","spot","star","stem","step","stop","such","suit","swap","swim","saber","sauce","serve","shade","shake","shame","sharp","shelf","shell","shift","shock","shoot","shore","short","shout","siege","siren","skill","skull","sonic","surge",
    "scan","scar","scalp","scamp","scary","scorch","scout","scowl","scorn","scene","scent","scheme","scope","score",
    "scrap","scream","screen","screw","script","scroll","scrub","scratch","scramble","scrawl","screech",
    "shed","shin","ship","shop","show","shut","shaft","sheer","shatter","shelter","shimmer","shiver","shriek","shadow","shallow","share","shark","shear","sheen","sheet","shield","shine","shove","shower","shrewd","shroud","shrug","shudder",
    "skin","skip","skill","skull","skirt","sketch","skew","skid","skim","skunk",
    "slam","slap","slip","slow","slant","slash","sleek","slick","slime","sling","slope","sloth","slump","slain","slang","slate","slave","sleet","slight","slim","slog","slouch","slug","slur",
    "smack","smart","smash","smear","smell","smirk","smoky","smite","smooth","smother",
    "snap","snow","snare","sneak","sneer","sniff","snore","snag","snarl","snatch","snide","snip","snob","snoop","snout","snub","snuff",
    "span","spin","spot","spade","spare","spark","spawn","spear","speck","speed","spill","spine","spite","spook","spore","spout","spray","space","spasm","speak","spew","spike","spoil","sport","sprawl","spread","spring","sprint","sprout","spruce","spurt",
    "splash","splendor","splinter","split","splay","splice","splurge",
    "squad","squat","squeal","squeeze","squint","squirm","squirt","square","squid","squash",
    "stab","staff","stain","stale","stall","stamp","stark","start","state","steam","steel","steep","steer","stern","stiff","still","sting","stink","stomp","stone","storm","stout","straw","stray","strip","strut","stuck","study","stump","stung","stunt","stage","stalk","stand","stare","starve","stay","steal","stew","stick","stir","stock","stoke","store","story","stove","streak","stride","strike","string","strive","stroke","strong","struck","struggle","stubborn",
    "stroll","stream","street","stress","stretch","strap","strand","strangle","strategy",
    "swap","swim","swamp","swarm","swear","sweep","swell","swift","swipe","swirl","swoop","swat","sway","sweat","sweet","swept","swing","swivel","sword",
    "tail","tale","talk","tall","tank","task","team","tear","tell","term","text","tide","tier","till","time","toad","toll","tomb","tone","tool","torn","toss","tour","town","tube","tune","turn","twin","type","talon","taunt","tense","thorn","tiger","titan","toast","token","torch","touch","tough","toxic","tulip","twirl","tyrant",
    "thatch","thorny","thrash","thrill","throat","thrust","thud","thug","thump","think","thick","thin","thing","third","those","thought","threat","three","threw","thrive","through","throw","thumb","thunder",
    "trap","trek","trim","trio","trip","true","trace","track","trade","trail","train","trend","trial","tribe","trick","troop","truce","trunk","trust","truth","tragic","trample","tranquil","transfer","transform","trauma","travel","traverse","treacherous","tremble","trench","trespass","triumph","trivial",
    "ugly","undo","unit","upon","urge","used","user","ultra","uncle","under","union","until","upper","upset","utmost","utter",
    "unify","unite","unity","uproar","uproot","upturn","unbind","undone","unfold","unhinge","unmask","unravel","unseat","unveil","unwind","undue","unfit","unkind","unlit","unruly","unsung","untie","unwrap","uncertain","undying","unfair","unique","unlock","unrest","unsafe","untamed","unusual",
    "upbeat","update","uphold","upshot","upend","upright","upscale","upside","upstart","uptown","upward","urban","urgent","usurp",
    "vain","vale","vast","veil","vein","very","view","vine","void","volt","vote","vow","vague","valid","value","valor","vapor","vault","verse","viral","virus","visit","vital","vivid","vocal","voice","vouch","vagrant","valiant","vengeance","venture","vicious","vigilant","violent","virtue","volatile","voracious","vengeful","versatile","veteran","vivacious",
    "wade","wage","wake","walk","wall","wand","ward","warm","warn","warp","wash","wave","weak","weld","well","went","west","wide","wild","will","wind","wine","wing","wink","wire","wise","wish","woke","wolf","wood","wore","work","worm","worn","wrap","waste","watch","water","weary","weave","wedge","weird","wrath","wrong","wander","warrant","warlord","watchful","wayward","wretched","wistful","withstand",
    "whale","wheat","wheel","white","whole","wield","wheeze","whirl","whisk","wicked","whisper","whistle","whimper","whip","whiz",
    "wren","wreck","wring","wrist","wraith","wrangle","wreath","writhe","wrestle","wretch","wrote",
    "xray","xenon","xylem","xerox","xebec","xylophone","xenial","xanthic","xiphoid",
    "yard","yarn","year","yell","your","youth","yawn","yoke","yearn","young","yummy","yacht","yield","yeast","yelp",
    "zeal","zero","zone","zoom","zinc","zap","zest","zilch","zippy","zombie","zigzag","zenith","zealot","zinger","zipper","zodiac"
}

-- Deduplicate
local seen = {}
local WordList = {}
for _, w in ipairs(AllWords) do
    local lw = string.lower(w)
    if not seen[lw] then
        seen[lw] = true
        table.insert(WordList, lw)
    end
end

local function searchPrefix(prefix)
    prefix = string.lower(prefix)
    local matches = {}
    for _, word in ipairs(WordList) do
        if string.sub(word, 1, #prefix) == prefix then
            table.insert(matches, word)
        end
    end
    table.sort(matches, function(a, b) return #a < #b end)
    return matches
end

-- ============================================================
-- GUI
-- ============================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Clean up old instance
local old = PlayerGui:FindFirstChild("LastLetterHub")
if old then old:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "LastLetterHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder = 999
ScreenGui.Parent = PlayerGui

-- ============================================================
-- THEME
-- ============================================================
local C = {
    BG          = Color3.fromRGB(10, 11, 16),
    SURFACE     = Color3.fromRGB(17, 19, 28),
    SURFACE2    = Color3.fromRGB(24, 27, 40),
    ACCENT      = Color3.fromRGB(99, 179, 255),
    ACCENT2     = Color3.fromRGB(59, 130, 200),
    TEXT        = Color3.fromRGB(220, 228, 245),
    SUBTEXT     = Color3.fromRGB(110, 125, 160),
    KEY_DEFAULT = Color3.fromRGB(28, 32, 50),
    KEY_ACTIVE  = Color3.fromRGB(99, 179, 255),
    KEY_HOVER   = Color3.fromRGB(40, 48, 75),
    RESET       = Color3.fromRGB(180, 60, 60),
    GREEN       = Color3.fromRGB(80, 200, 120),
}

-- ============================================================
-- MAIN WINDOW
-- ============================================================
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 460, 0, 580)
Main.Position = UDim2.new(0, 20, 0.5, -290)
Main.BackgroundColor3 = C.BG
Main.BorderSizePixel = 0
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

-- Drop shadow
local Shadow = Instance.new("ImageLabel")
Shadow.Size = UDim2.new(1, 40, 1, 40)
Shadow.Position = UDim2.new(0, -20, 0, -20)
Shadow.BackgroundTransparency = 1
Shadow.Image = "rbxassetid://6014261993"
Shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
Shadow.ImageTransparency = 0.5
Shadow.ScaleType = Enum.ScaleType.Slice
Shadow.SliceCenter = Rect.new(49, 49, 450, 450)
Shadow.ZIndex = 0
Shadow.Parent = Main

-- ============================================================
-- TITLE BAR
-- ============================================================
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 44)
TitleBar.BackgroundColor3 = C.SURFACE
TitleBar.BorderSizePixel = 0
TitleBar.Parent = Main
local TitleCorner = Instance.new("UICorner", TitleBar)
TitleCorner.CornerRadius = UDim.new(0, 12)
-- Fix bottom corners
local TitleFix = Instance.new("Frame")
TitleFix.Size = UDim2.new(1, 0, 0.5, 0)
TitleFix.Position = UDim2.new(0, 0, 0.5, 0)
TitleFix.BackgroundColor3 = C.SURFACE
TitleFix.BorderSizePixel = 0
TitleFix.Parent = TitleBar

-- Accent line under title
local AccentLine = Instance.new("Frame")
AccentLine.Size = UDim2.new(1, 0, 0, 2)
AccentLine.Position = UDim2.new(0, 0, 1, -2)
AccentLine.BackgroundColor3 = C.ACCENT
AccentLine.BorderSizePixel = 0
AccentLine.Parent = TitleBar

local TitleIcon = Instance.new("TextLabel")
TitleIcon.Size = UDim2.new(0, 30, 1, 0)
TitleIcon.Position = UDim2.new(0, 12, 0, 0)
TitleIcon.BackgroundTransparency = 1
TitleIcon.Text = "⚡"
TitleIcon.TextSize = 16
TitleIcon.Font = Enum.Font.Gotham
TitleIcon.Parent = TitleBar

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -100, 1, 0)
TitleLabel.Position = UDim2.new(0, 40, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "LAST LETTER HUB"
TitleLabel.TextColor3 = C.TEXT
TitleLabel.TextSize = 13
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.LetterSpacing = 3
TitleLabel.Parent = TitleBar

-- Close button
local function makeHeaderBtn(text, color, xOffset)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 28, 0, 28)
    btn.Position = UDim2.new(1, xOffset, 0.5, -14)
    btn.BackgroundColor3 = color
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255,255,255)
    btn.TextSize = 12
    btn.Font = Enum.Font.GothamBold
    btn.BorderSizePixel = 0
    btn.Parent = TitleBar
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    return btn
end

local CloseBtn = makeHeaderBtn("✕", Color3.fromRGB(200, 60, 60), -10)
local MinBtn = makeHeaderBtn("—", Color3.fromRGB(60, 60, 80), -44)

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

local minimized = false
local ContentHolder

MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    if ContentHolder then
        ContentHolder.Visible = not minimized
    end
    Main.Size = minimized and UDim2.new(0, 460, 0, 44) or UDim2.new(0, 460, 0, 580)
end)

-- Drag
local dragging, dragStart, startPos
TitleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- ============================================================
-- CONTENT
-- ============================================================
ContentHolder = Instance.new("Frame")
ContentHolder.Size = UDim2.new(1, 0, 1, -44)
ContentHolder.Position = UDim2.new(0, 0, 0, 44)
ContentHolder.BackgroundTransparency = 1
ContentHolder.Parent = Main

local Pad = Instance.new("UIPadding", ContentHolder)
Pad.PaddingLeft = UDim.new(0, 14)
Pad.PaddingRight = UDim.new(0, 14)
Pad.PaddingTop = UDim.new(0, 12)
Pad.PaddingBottom = UDim.new(0, 12)

-- ============================================================
-- CHAIN DISPLAY
-- ============================================================
local ChainBg = Instance.new("Frame")
ChainBg.Size = UDim2.new(1, 0, 0, 48)
ChainBg.BackgroundColor3 = C.SURFACE
ChainBg.BorderSizePixel = 0
ChainBg.Parent = ContentHolder
Instance.new("UICorner", ChainBg).CornerRadius = UDim.new(0, 8)

local ChainLabel = Instance.new("TextLabel")
ChainLabel.Size = UDim2.new(0.5, -8, 1, 0)
ChainLabel.Position = UDim2.new(0, 14, 0, 0)
ChainLabel.BackgroundTransparency = 1
ChainLabel.Text = "—"
ChainLabel.TextColor3 = C.ACCENT
ChainLabel.TextSize = 26
ChainLabel.Font = Enum.Font.GothamBold
ChainLabel.TextXAlignment = Enum.TextXAlignment.Left
ChainLabel.Parent = ChainBg

local ChainCount = Instance.new("TextLabel")
ChainCount.Size = UDim2.new(0.5, -8, 1, 0)
ChainCount.Position = UDim2.new(0.5, 0, 0, 0)
ChainCount.BackgroundTransparency = 1
ChainCount.Text = "0 words"
ChainCount.TextColor3 = C.SUBTEXT
ChainCount.TextSize = 12
ChainCount.Font = Enum.Font.Gotham
ChainCount.TextXAlignment = Enum.TextXAlignment.Right
ChainCount.Parent = ChainBg

-- Reset button
local ResetBtn = Instance.new("TextButton")
ResetBtn.Size = UDim2.new(0, 70, 0, 28)
ResetBtn.Position = UDim2.new(1, -84, 0.5, -14)
ResetBtn.BackgroundColor3 = C.RESET
ResetBtn.Text = "RESET"
ResetBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ResetBtn.TextSize = 11
ResetBtn.Font = Enum.Font.GothamBold
ResetBtn.BorderSizePixel = 0
ResetBtn.Parent = ChainBg
Instance.new("UICorner", ResetBtn).CornerRadius = UDim.new(0, 6)

-- ============================================================
-- WORD LIST
-- ============================================================
local ListLabel = Instance.new("TextLabel")
ListLabel.Size = UDim2.new(1, 0, 0, 20)
ListLabel.Position = UDim2.new(0, 0, 0, 68)
ListLabel.BackgroundTransparency = 1
ListLabel.Text = "MATCHING WORDS"
ListLabel.TextColor3 = C.SUBTEXT
ListLabel.TextSize = 10
ListLabel.Font = Enum.Font.GothamBold
ListLabel.TextXAlignment = Enum.TextXAlignment.Left
ListLabel.LetterSpacing = 3
ListLabel.Parent = ContentHolder

local ScrollBg = Instance.new("Frame")
ScrollBg.Size = UDim2.new(1, 0, 0, 190)
ScrollBg.Position = UDim2.new(0, 0, 0, 92)
ScrollBg.BackgroundColor3 = C.SURFACE
ScrollBg.BorderSizePixel = 0
ScrollBg.Parent = ContentHolder
Instance.new("UICorner", ScrollBg).CornerRadius = UDim.new(0, 8)

local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1, -8, 1, -8)
Scroll.Position = UDim2.new(0, 4, 0, 4)
Scroll.BackgroundTransparency = 1
Scroll.BorderSizePixel = 0
Scroll.ScrollBarThickness = 3
Scroll.ScrollBarImageColor3 = C.ACCENT
Scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
Scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
Scroll.Parent = ScrollBg

local WordGrid = Instance.new("Frame")
WordGrid.Size = UDim2.new(1, 0, 1, 0)
WordGrid.AutomaticSize = Enum.AutomaticSize.Y
WordGrid.BackgroundTransparency = 1
WordGrid.Parent = Scroll

local GridLayout = Instance.new("UIGridLayout", WordGrid)
GridLayout.CellSize = UDim2.new(0.25, -4, 0, 28)
GridLayout.CellPadding = UDim2.new(0, 4, 0, 4)

local GridPad = Instance.new("UIPadding", WordGrid)
GridPad.PaddingLeft = UDim.new(0, 4)
GridPad.PaddingTop = UDim.new(0, 4)
GridPad.PaddingRight = UDim.new(0, 4)
GridPad.PaddingBottom = UDim.new(0, 4)

-- ============================================================
-- KEYBOARD SECTION LABEL
-- ============================================================
local KbLabel = Instance.new("TextLabel")
KbLabel.Size = UDim2.new(1, 0, 0, 20)
KbLabel.Position = UDim2.new(0, 0, 0, 292)
KbLabel.BackgroundTransparency = 1
KbLabel.Text = "KEYBOARD"
KbLabel.TextColor3 = C.SUBTEXT
KbLabel.TextSize = 10
KbLabel.Font = Enum.Font.GothamBold
KbLabel.TextXAlignment = Enum.TextXAlignment.Left
KbLabel.LetterSpacing = 3
KbLabel.Parent = ContentHolder

-- ============================================================
-- KEYBOARD ROWS
-- ============================================================
local KbFrame = Instance.new("Frame")
KbFrame.Size = UDim2.new(1, 0, 0, 218)
KbFrame.Position = UDim2.new(0, 0, 0, 316)
KbFrame.BackgroundTransparency = 1
KbFrame.Parent = ContentHolder

local rows = {
    {"Q","W","E","R","T","Y","U","I","O","P"},
    {"A","S","D","F","G","H","J","K","L"},
    {"Z","X","C","V","B","N","M"}
}

local KEY_H = 42
local KEY_GAP = 5
local keyButtons = {}
local chain = ""

local function getWordCount(prefix)
    return #searchPrefix(prefix)
end

local function updateWordList(prefix)
    -- Clear
    for _, child in ipairs(WordGrid:GetChildren()) do
        if child:IsA("TextButton") or child:IsA("TextLabel") then
            child:Destroy()
        end
    end

    if prefix == "" then
        ChainLabel.Text = "—"
        ChainCount.Text = "type a letter"
        return
    end

    ChainLabel.Text = prefix
    local matches = searchPrefix(prefix)
    ChainCount.Text = #matches .. " words"

    for _, word in ipairs(matches) do
        local btn = Instance.new("TextButton")
        btn.BackgroundColor3 = C.SURFACE2
        btn.Text = string.upper(word)
        btn.TextColor3 = C.TEXT
        btn.TextSize = 11
        btn.Font = Enum.Font.GothamBold
        btn.BorderSizePixel = 0
        btn.AutoButtonColor = false
        btn.Parent = WordGrid
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)

        -- Copy to clipboard on click
        btn.MouseButton1Click:Connect(function()
            setclipboard(word)
            btn.BackgroundColor3 = C.GREEN
            btn.TextColor3 = Color3.fromRGB(10,11,16)
            task.delay(0.6, function()
                btn.BackgroundColor3 = C.SURFACE2
                btn.TextColor3 = C.TEXT
            end)
        end)

        btn.MouseEnter:Connect(function()
            btn.BackgroundColor3 = C.KEY_HOVER
        end)
        btn.MouseLeave:Connect(function()
            btn.BackgroundColor3 = C.SURFACE2
        end)
    end
end

local function highlightKeys()
    for letter, btn in pairs(keyButtons) do
        if string.find(chain, letter, 1, true) == 1 or
           (#chain > 0 and string.sub(chain, #chain, #chain) == letter) then
            -- part of chain
        end
        -- Reset all
        local inChain = false
        for i = 1, #chain do
            if string.sub(chain, i, i) == letter then
                inChain = true
                break
            end
        end
        if inChain then
            btn.BackgroundColor3 = C.ACCENT
            btn.TextColor3 = Color3.fromRGB(10, 11, 16)
        else
            btn.BackgroundColor3 = C.KEY_DEFAULT
            btn.TextColor3 = C.TEXT
        end
    end
end

local function addToChain(letter)
    if #chain >= 3 then return end
    chain = chain .. letter
    highlightKeys()
    updateWordList(chain)
end

local function resetChain()
    chain = ""
    highlightKeys()
    updateWordList("")
end

ResetBtn.MouseButton1Click:Connect(resetChain)

-- Build keyboard rows
for rowIdx, row in ipairs(rows) do
    local totalKeys = #row
    local keyW = math.floor((432 - (totalKeys - 1) * KEY_GAP) / totalKeys)
    local totalWidth = totalKeys * keyW + (totalKeys - 1) * KEY_GAP
    local startX = math.floor((432 - totalWidth) / 2)
    local yPos = (rowIdx - 1) * (KEY_H + KEY_GAP)

    for colIdx, letter in ipairs(row) do
        local xPos = startX + (colIdx - 1) * (keyW + KEY_GAP)

        local keyBtn = Instance.new("TextButton")
        keyBtn.Size = UDim2.new(0, keyW, 0, KEY_H)
        keyBtn.Position = UDim2.new(0, xPos, 0, yPos)
        keyBtn.BackgroundColor3 = C.KEY_DEFAULT
        keyBtn.Text = letter
        keyBtn.TextColor3 = C.TEXT
        keyBtn.TextSize = 14
        keyBtn.Font = Enum.Font.GothamBold
        keyBtn.BorderSizePixel = 0
        keyBtn.AutoButtonColor = false
        keyBtn.Parent = KbFrame
        Instance.new("UICorner", keyBtn).CornerRadius = UDim.new(0, 6)

        keyButtons[letter] = keyBtn

        keyBtn.MouseEnter:Connect(function()
            if keyBtn.BackgroundColor3 ~= C.ACCENT then
                keyBtn.BackgroundColor3 = C.KEY_HOVER
            end
        end)
        keyBtn.MouseLeave:Connect(function()
            if keyBtn.BackgroundColor3 ~= C.ACCENT then
                keyBtn.BackgroundColor3 = C.KEY_DEFAULT
            end
        end)
        keyBtn.MouseButton1Click:Connect(function()
            addToChain(letter)
        end)
    end
end

-- Backspace key
local BackKey = Instance.new("TextButton")
BackKey.Size = UDim2.new(0, 80, 0, KEY_H)
BackKey.Position = UDim2.new(0, 352, 0, 2 * (KEY_H + KEY_GAP))
BackKey.BackgroundColor3 = C.RESET
BackKey.Text = "⌫"
BackKey.TextColor3 = Color3.fromRGB(255, 255, 255)
BackKey.TextSize = 16
BackKey.Font = Enum.Font.GothamBold
BackKey.BorderSizePixel = 0
BackKey.AutoButtonColor = false
BackKey.Parent = KbFrame
Instance.new("UICorner", BackKey).CornerRadius = UDim.new(0, 6)

BackKey.MouseButton1Click:Connect(function()
    if #chain > 0 then
        chain = string.sub(chain, 1, #chain - 1)
        highlightKeys()
        updateWordList(chain == "" and "" or chain)
    end
end)

-- ============================================================
-- FOOTER
-- ============================================================
local Footer = Instance.new("TextLabel")
Footer.Size = UDim2.new(1, 0, 0, 16)
Footer.Position = UDim2.new(0, 0, 0, 542)
Footer.BackgroundTransparency = 1
Footer.Text = "click a word to copy it  •  max 3 letters"
Footer.TextColor3 = C.SUBTEXT
Footer.TextSize = 10
Footer.Font = Enum.Font.Gotham
Footer.TextXAlignment = Enum.TextXAlignment.Center
Footer.Parent = ContentHolder

print("[LastLetterHub] Loaded!")

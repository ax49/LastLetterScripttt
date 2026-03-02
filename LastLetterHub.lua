-- Last Letter Hub v2.0
-- Drawing API overlay for Matcha LuaVM
-- Uses correct Matcha patterns: iskeypressed, isrbxactive, task.wait
-- Drag title bar | Click letters to build chain | Click word to copy it

local AllWords = {
    "abide","abort","above","abuse","abyss","acid","acorn","act","acute","adapt","adept","adore","adult","after","again","age","agent","agony","ahead","aid","aim","air","akin","allay","allot","aloft","aloof","along","alter","amber","amble","amend","among","ample","amuse","angel","angle","angry","ankle","annex","antic","anvil","apex","apple","apron","arbor","arch","ardor","area","argue","arise","army","aroma","arose","arrow","art","aside","ask","atlas","atone","attic","audit","avail","avert","avoid","award","aware","axe","azure","ace","ale",
    "abrupt","absent","absorb","abound","ablaze","aboard","access","accent","ache","achieve","acclaim","accrue","accuse","across","action","active","actor","adhere","adjust","admire","admit","adopt","adrift","advance","advent","advice","advise","afford","afloat","afraid","affirm","agree","agile","alarm","album","alert","align","alley","allow","allure","almost","alone","alpine","altar","always","amaze","ambush","anchor","anger","anguish","annoy","answer","antler","apart","appeal","appear","apply","arcade","armor","arrest","arrive","ascend","aspect","assail","asset","assist","assume","assure","attack","attend","attract","attain","avenge","avid","await","awake","awful","awkward","awry",
    "bail","bake","ball","barn","base","bath","bead","beam","bean","beat","beef","bell","belt","bend","bike","bird","bite","bold","bone","book","bore","born","boss","bowl","buck","bulk","bull","burn","burst","blow","blue","black","blade","blame","blast","blaze","bleed","blend","bless","blind","block","blood","bloom","blot","bluff","blunt","blurt","bliss","brace","brave","brawl","bread","brew","brick","bride","brief","bright","bring","brisk","broke","brood","broth","brown","brush","brute","brand","braid","branch","breach","breed","breeze",
    "cake","call","calm","camp","card","care","cart","case","cash","cast","cave","cell","coin","cold","cool","copy","cord","core","corn","cost","cove","crew","crop","crow","cure","curl","chain","chalk","chance","change","chase","check","cheek","cheer","chess","chest","chew","chief","child","chip","chop","chant","charm","chart","choir","chord","chuck","churn","cider","choke","choose","chore","claim","class","clean","clear","click","cliff","climb","clip","clock","close","cloud","club","clue","clang","clank","clash","claw","clink","cloak","clown","clump","crack","craft","crane","crash","crawl","creak","creed","crest","crisp","crook","cross","crowd","crown","crush","crypt","crave","crazy","crumble","cruel",
    "dance","dark","data","date","dawn","dead","deal","dear","deck","deep","deny","desk","dial","dice","diet","dirt","dish","disk","dive","dock","dome","done","door","dose","down","drum","duck","duel","dune","dusk","dust","dandy","daunt","dazzle","decay","delay","dense","depth","devil","dizzy","dodge","doubt","draw","dream","dress","drift","drink","drive","drop","dread","drool","droop","drove","drown","drunk","drape","drawl","dragon","drench","drill","drizzle","dwell","dwarf","dwindle",
    "each","earn","ease","east","edge","edit","epic","even","ever","evil","exam","exit","eager","early","ebony","eerie","elder","enemy","enjoy","enter","entry","envoy","erode","error","evade","event","exert","elbow","elect","elite","elope","elate","embark","emblem","emerge","employ","empty","empower","embrace","enact","endow","envy","equal","equip","erupt","essay","enchant","endure","energy","engage","engulf","ensure","entire","enrich","ensue","enrage","enroll","exact","excel","exist","expel","extra","exceed","excite","exhaust","expand","expect","expose","extend","exile","exotic","explode","explore","export","express",
    "face","fact","fail","fair","fake","fall","fame","farm","fast","fate","fear","feed","feel","fell","felt","fend","file","fill","film","find","fire","fish","fist","foam","fold","folk","fond","foot","fork","form","fort","free","fuel","full","fund","fuse","fancy","feast","feral","fever","fiend","flag","flame","flat","flaw","flee","flex","flip","flow","flash","flask","fleet","flesh","flint","flock","flood","floor","flour","fluid","fluke","flute","flare","flank","flair","floss","flung","flurry","frail","frame","frank","fraud","freak","fresh","frisk","front","frost","froth","fruit","frown","frenzy","fracture",
    "gain","game","gate","gave","gaze","gear","gene","gift","girl","give","glad","glow","glue","goal","gone","good","gown","grab","gust","gauze","ghost","gland","grace","graze","greed","grief","grime","groan","grove","growl","glare","gleam","glide","glint","gloat","gloom","gloss","glove","glaze","glimmer","glimpse","glitter","grade","grain","grand","grant","grasp","grass","grave","great","green","grew","grid","grin","grip","grow","gruff","grunt","gravel","groom","gross","ground","group","grumble",
    "half","hall","halt","hand","hang","hard","harm","harp","hash","hate","have","heal","heap","heat","heel","held","helm","help","herb","herd","hero","hide","high","hill","hint","hole","home","hood","hook","hope","horn","host","hour","huge","hull","hunt","hush","haste","haven","haunt","harsh","hardy","hatch","hedge","hefty","hoard","honey","honor","hound",
    "idea","idle","inch","into","iron","item","icon","isle","itch","image","ideal","igloo","inner","input","irate","ivory","impact","impair","impede","improve","impulse","imply","impose","import","immerse","index","infect","inform","inject","insert","insist","intact","intend","invade","invite","ignite","ignore","incite","indulge","infuse","insane","inspire","intense","invent","invest","invoke",
    "jade","jail","jest","join","joke","jump","just","jab","jack","jar","jaw","jazz","jolt","jaguar","javelin","jealous","jester","jewel","jockey","jostle","jovial","joyful","jungle","keen","keep","kick","kind","king","knew","know","kayak","kernel","kitten","kudos","karma","kindle","knit","knob","knot","knack","knave","knife","knight","kneel","knoll","knuckle",
    "lake","lamp","land","lane","lark","last","late","lava","lawn","lead","leaf","lean","leap","left","lend","lens","lick","life","lift","like","lime","line","link","lion","list","live","load","loan","lock","loft","lone","long","look","loom","loop","lore","loss","loud","love","luck","lush","lance","laugh","layer","learn","light","lodge","lunar","lunge",
    "made","mail","main","make","mall","mane","mark","mask","mass","mast","mate","maze","meal","mean","meet","melt","mesh","mild","milk","mill","mind","mine","mint","mist","mock","mode","mole","mood","moon","more","most","move","muck","mule","must","magic","manor","maple","marsh","merit","metal","might","mirth","morph","mound","mount","mourn","muddy","murky","muscle",
    "nail","name","nest","next","nice","nine","node","none","noon","norm","nose","note","noun","null","numb","noble","night","nerve","naive","naval","negate","nimble","noise","nomad","notch","novel","nudge",
    "oath","obey","once","only","open","oval","oven","over","oak","odd","old","olive","onset","optic","orbit","order","outer","ocean","offer","often","omega","opera","organ","object","observe","obtain","occupy","offend","oppose","optimal","opulent","outwit","outlaw","outrun","outrage","outcome","outpost","overwhelm","overcome","overlap","overthrow",
    "pace","pack","page","pain","pale","park","part","pass","past","path","peak","peer","pick","pile","pine","pipe","plan","play","plot","plow","plum","plus","poem","pole","pond","poor","port","pose","post","pour","prey","prod","pull","pump","pure","push","panel","panic","paper","paste","patch","pause","peach","pearl","phase","pilot","pinch","pivot","point","poise","pound","power","prank","pulse","punch","purge","plank","plant","pluck","plume","plump","plain","plateau","plunge","plenty","pledge","plead","press","price","pride","prime","prize","probe","proud","prune","prowl","prayer","preach","precise","prefer","prepare","present","prevent","prince","prison","problem","promise","protect","protest","provide","provoke","pursue","phone","photo","phrase","phantom",
    "quad","quiz","quit","quite","queen","query","quick","quiet","quirk","quest","quill","quiver","quaint","quaff","qualm","quash","quell","quorum","quota","quote",
    "race","rack","rage","rain","ramp","rank","rare","rash","rate","read","real","reap","reel","rely","rent","rest","ride","ring","rise","risk","road","roam","roar","rock","role","roll","roof","room","root","rope","rose","ruin","rule","rush","rabid","rapid","reach","realm","rebel","reign","relax","relic","renew","repel","rescue","resist","reveal","revive","rigid","rival","rivet","rough","round","rouse","ruddy","rugged","rumble",
    "safe","sage","sail","sake","sale","salt","sand","sane","save","seal","seam","self","sell","send","side","sign","silk","silo","sing","sink","site","size","some","song","soul","star","stem","step","stop","such","suit","swap","swim","saber","sauce","serve","shade","shake","shame","sharp","shelf","shell","shift","shock","shoot","shore","short","shout","siege","siren","skill","skull","sonic","surge","scan","scar","scalp","scamp","scary","scorch","scout","scowl","scorn","scene","scent","scheme","scope","score","scrap","scream","screen","screw","script","scroll","scrub","scratch","scramble","scrawl","screech","shed","shin","ship","shop","show","shut","shaft","sheer","shatter","shelter","shimmer","shiver","shriek","shadow","share","shark","shear","sheet","shield","shine","shove","shower","shrewd","shroud","shrug","shudder","skin","skip","skirt","sketch","skew","skid","skim","skunk","slam","slap","slip","slow","slant","slash","sleek","slick","slime","sling","slope","sloth","slump","slain","slang","slate","slave","sleet","slight","slim","slog","slouch","slug","slur","smack","smart","smash","smear","smell","smirk","smoky","smite","smooth","smother","snap","snow","snare","sneak","sneer","sniff","snore","snag","snarl","snatch","snide","snip","snob","snoop","snout","snub","snuff","spade","spare","spark","spawn","spear","speck","speed","spill","spine","spite","spook","spore","spout","spray","space","spasm","speak","spew","spike","spoil","sport","sprawl","spread","spring","sprint","sprout","spruce","spurt","splash","splendor","splinter","split","splay","splice","splurge","squad","squat","squeal","squeeze","squint","squirm","squirt","square","squid","squash","stab","staff","stain","stale","stall","stamp","stark","start","state","steam","steel","steep","steer","stern","stiff","still","sting","stink","stomp","stone","storm","stout","straw","stray","strip","strut","stuck","study","stump","stung","stunt","stage","stalk","stand","stare","starve","stay","steal","stew","stick","stir","stock","stoke","store","story","stove","streak","stride","strike","string","strive","stroke","strong","struck","struggle","stubborn","stroll","stream","street","stress","stretch","strap","strand","strangle","strategy","swamp","swarm","swear","sweep","swell","swift","swipe","swirl","swoop","swat","sway","sweat","sweet","swept","swing","swivel","sword",
    "tail","tale","talk","tall","tank","task","team","tear","tell","term","text","tide","tier","till","time","toad","toll","tomb","tone","tool","torn","toss","tour","town","tube","tune","turn","twin","type","talon","taunt","tense","thorn","tiger","titan","toast","token","torch","touch","tough","toxic","tulip","twirl","tyrant","thatch","thorny","thrash","thrill","throat","thrust","thud","thug","thump","think","thick","thin","thing","third","those","thought","threat","three","threw","thrive","through","throw","thumb","thunder","trap","trek","trim","trio","trip","true","trace","track","trade","trail","train","trend","trial","tribe","trick","troop","truce","trunk","trust","truth","tragic","trample","tranquil","transfer","transform","trauma","travel","treacherous","tremble","trench","trespass","triumph","trivial",
    "ugly","undo","unit","upon","urge","used","user","ultra","uncle","under","union","until","upper","upset","utmost","utter","unify","unite","unity","uproar","uproot","upturn","unbind","undone","unfold","unhinge","unmask","unravel","unseat","unveil","unwind","undue","unfit","unkind","unlit","unruly","unsung","untie","unwrap","uncertain","undying","unfair","unique","unlock","unrest","unsafe","untamed","unusual","upbeat","update","uphold","upshot","upend","upright","upscale","upside","upstart","uptown","upward","urban","urgent","usurp",
    "vain","vale","vast","veil","vein","very","view","vine","void","volt","vote","vow","vague","valid","value","valor","vapor","vault","verse","viral","virus","visit","vital","vivid","vocal","voice","vouch","vagrant","valiant","vengeance","venture","vicious","vigilant","violent","virtue","volatile","voracious","vengeful","versatile","veteran","vivacious",
    "wade","wage","wake","walk","wall","wand","ward","warm","warn","warp","wash","wave","weak","weld","well","went","west","wide","wild","will","wind","wine","wing","wink","wire","wise","wish","woke","wolf","wood","wore","work","worm","worn","wrap","waste","watch","water","weary","weave","wedge","weird","wrath","wrong","wander","warrant","warlord","watchful","wayward","wretched","wistful","withstand","whale","wheat","wheel","white","whole","wield","wheeze","whirl","whisk","wicked","whisper","whistle","whimper","whip","whiz","wren","wreck","wring","wrist","wraith","wrangle","wreath","writhe","wrestle","wretch","wrote",
    "xray","xenon","xylem","xerox","xebec","xylophone","xenial","xanthic","xiphoid",
    "yard","yarn","year","yell","your","youth","yawn","yoke","yearn","young","yummy","yacht","yield","yeast","yelp",
    "zeal","zero","zone","zoom","zinc","zap","zest","zilch","zippy","zombie","zigzag","zenith","zealot","zinger","zipper","zodiac"
}

local seen = {}; local WordList = {}
for _,w in ipairs(AllWords) do local lw=w:lower(); if not seen[lw] then seen[lw]=true; table.insert(WordList,lw) end end

local function searchPrefix(prefix)
    prefix = prefix:lower(); local m = {}
    for _,word in ipairs(WordList) do if word:sub(1,#prefix)==prefix then table.insert(m,word) end end
    table.sort(m, function(a,b) return #a<#b end); return m
end

-- Drawing helpers
local function sq(fill,col) local s=Drawing.new("Square"); s.Filled=fill; s.Color=col or Color3.new(1,1,1); s.Transparency=1; s.Thickness=1; s.Visible=false; return s end
local function tx(str,col,sz) local t=Drawing.new("Text"); t.Text=str or ""; t.Color=col or Color3.new(1,1,1); t.Size=sz or 13; t.Outline=true; t.Font=Drawing.Fonts.System; t.Visible=false; return t end
local function hov(mx,my,x,y,w,h) return mx>=x and mx<=x+w and my>=y and my<=y+h end

-- Theme
local BG=Color3.fromRGB(15,16,24); local SURF=Color3.fromRGB(22,25,38); local SURF2=Color3.fromRGB(30,34,52)
local ACC=Color3.fromRGB(90,165,255); local ACCD=Color3.fromRGB(40,90,170)
local TXT=Color3.fromRGB(220,228,245); local SUB=Color3.fromRGB(100,115,155)
local RED=Color3.fromRGB(200,60,60); local GREEN=Color3.fromRGB(65,200,105)
local BLACK=Color3.fromRGB(0,0,0); local BRD=Color3.fromRGB(38,44,68)

-- Layout constants
local WX,WY = 30,80; local WW,WH = 430,555; local TH=28; local PAD=10
local CHAIN_Y=TH+PAD; local CHAIN_H=46
local WLBL_Y=CHAIN_Y+CHAIN_H+8; local WORDS_Y=WLBL_Y+14; local WORDS_H=168
local KLBL_Y=WORDS_Y+WORDS_H+10; local KB_Y=KLBL_Y+14
local KROW={0,44,88}; local KH=36
local ROWS={{"Q","W","E","R","T","Y","U","I","O","P"},{"A","S","D","F","G","H","J","K","L"},{"Z","X","C","V","B","N","M"}}

-- Create all drawings
local dCrust=sq(false,BLACK); local dBrd=sq(false,BRD); local dBG=sq(true,BG)
local dTBG=sq(true,SURF); local dAcc=sq(true,ACC); local dTtl=tx("LAST LETTER HUB",TXT,12)
local dCBG=sq(true,RED); local dCTx=tx("X",TXT,11)
local dChBG=sq(true,SURF); local dChL=tx("--",ACC,22); local dChC=tx("select a letter",SUB,11)
local dDelBG=sq(true,SURF2); local dDelT=tx("DEL",SUB,11)
local dRstBG=sq(true,RED); local dRstT=tx("RESET",TXT,11)
local dWL=tx("MATCHING WORDS",SUB,10); local dKL=tx("KEYBOARD",SUB,10)
local dWBG=sq(true,SURF); local dWBrd=sq(false,BRD)
local dUBG=sq(true,SURF2); local dDBG=sq(true,SURF2)
local dUT=tx("^",TXT,11); local dDT=tx("v",TXT,11)

local MAX_CELLS=20; local cells={}
for i=1,MAX_CELLS do cells[i]={bg=sq(true,SURF2), txt=tx("",TXT,11)} end

local keys={}
for _,row in ipairs(ROWS) do for _,L in ipairs(row) do keys[L]={bg=sq(true,SURF2), txt=tx(L,TXT,13)} end end

-- State
local chain=""; local matches={}; local scrollOff=0; local running=true
local dragging=false; local dragX=0; local dragY=0
local flashWord=""; local flashTime=0; local m1held=false

local function updateMatches()
    if chain=="" then matches={}; dChL.Text="--"; dChC.Text="select a letter"
    else matches=searchPrefix(chain); dChL.Text=chain; dChC.Text=#matches.." words" end
    scrollOff=0
end

-- Get mouse from Roblox (correct Matcha pattern)
local lp = game:GetService("Players").LocalPlayer
local mouse = lp:GetMouse()

local function step()
    -- Wait for Roblox window to be focused (from reference script)
    repeat task.wait() until isrbxactive()

    local mx,my = mouse.X, mouse.Y
    local now = os.clock()

    -- Input detection using iskeypressed (correct Matcha pattern from reference)
    local m1now = iskeypressed(0x01)
    local clicked = m1now and not m1held
    m1held = m1now

    -- Dragging
    if dragging then
        if m1now then WX=mx-dragX; WY=my-dragY else dragging=false end
        clicked=false
    end

    -- Title bar: close or start drag
    if clicked and hov(mx,my,WX,WY,WW,TH) then
        if hov(mx,my,WX+WW-30,WY+5,22,18) then
            running=false; return
        else
            dragging=true; dragX=mx-WX; dragY=my-WY; clicked=false
        end
    end

    -- DEL button
    if clicked and hov(mx,my,WX+WW-PAD-104,WY+CHAIN_Y+13,46,20) then
        if #chain>0 then chain=chain:sub(1,#chain-1); updateMatches() end; clicked=false
    end

    -- RESET button
    if clicked and hov(mx,my,WX+WW-PAD-54,WY+CHAIN_Y+13,46,20) then
        chain=""; updateMatches(); clicked=false
    end

    -- Keyboard
    if clicked then
        for ri,row in ipairs(ROWS) do
            local nk=#row; local kW=math.floor((WW-PAD*2-(nk-1)*4)/nk)
            local tW=nk*kW+(nk-1)*4; local sx=WX+PAD+math.floor((WW-PAD*2-tW)/2)
            local ry=WY+KB_Y+KROW[ri]
            for ci,L in ipairs(row) do
                local kx=sx+(ci-1)*(kW+4)
                if hov(mx,my,kx,ry,kW,KH) then
                    if #chain<3 then chain=chain..L; updateMatches() end
                    clicked=false; break
                end
            end
            if not clicked then break end
        end
    end

    -- Word cells
    if clicked then
        local cW=math.floor((WW-PAD*2-22-8)/4)
        for i=1,MAX_CELLS do
            local word=matches[scrollOff+i]; if not word then break end
            local col=(i-1)%4; local row=math.floor((i-1)/4)
            local px=WX+PAD+4+col*(cW+4); local py=WY+WORDS_Y+4+row*30
            if py+24<=WY+WORDS_Y+WORDS_H-4 and hov(mx,my,px,py,cW,24) then
                setclipboard(word); flashWord=word; flashTime=now; clicked=false; break
            end
        end
    end

    -- Scroll
    if clicked then
        local sx=WX+WW-PAD-18
        if hov(mx,my,sx,WY+WORDS_Y+4,18,18) then scrollOff=math.max(0,scrollOff-4); clicked=false
        elseif hov(mx,my,sx,WY+WORDS_Y+WORDS_H-22,18,18) then
            scrollOff=math.min(math.max(0,#matches-MAX_CELLS),scrollOff+4); clicked=false
        end
    end

    -- ===== DRAW =====

    -- Window chrome
    dCrust.Position=Vector2.new(WX,WY); dCrust.Size=Vector2.new(WW,WH); dCrust.Visible=true
    dBrd.Position=Vector2.new(WX+1,WY+1); dBrd.Size=Vector2.new(WW-2,WH-2); dBrd.Visible=true
    dBG.Position=Vector2.new(WX+2,WY+2); dBG.Size=Vector2.new(WW-4,WH-4); dBG.Visible=true
    dTBG.Position=Vector2.new(WX+2,WY+2); dTBG.Size=Vector2.new(WW-4,TH-2); dTBG.Visible=true
    dAcc.Position=Vector2.new(WX+2,WY+TH-2); dAcc.Size=Vector2.new(WW-4,2); dAcc.Visible=true
    dTtl.Position=Vector2.new(WX+10,WY+8); dTtl.Visible=true
    dCBG.Position=Vector2.new(WX+WW-30,WY+5); dCBG.Size=Vector2.new(22,18); dCBG.Visible=true
    dCTx.Position=Vector2.new(WX+WW-25,WY+8); dCTx.Visible=true

    -- Chain area
    local cy=WY+CHAIN_Y
    dChBG.Position=Vector2.new(WX+PAD,cy); dChBG.Size=Vector2.new(WW-PAD*2,CHAIN_H); dChBG.Visible=true
    dChL.Position=Vector2.new(WX+PAD+10,cy+6); dChL.Visible=true
    dChC.Position=Vector2.new(WX+PAD+10,cy+CHAIN_H-14); dChC.Visible=true
    local by2=cy+13
    dDelBG.Position=Vector2.new(WX+WW-PAD-104,by2); dDelBG.Size=Vector2.new(46,20); dDelBG.Visible=true
    dDelT.Position=Vector2.new(WX+WW-PAD-98,by2+5); dDelT.Visible=true
    dRstBG.Position=Vector2.new(WX+WW-PAD-54,by2); dRstBG.Size=Vector2.new(46,20); dRstBG.Visible=true
    dRstT.Position=Vector2.new(WX+WW-PAD-49,by2+5); dRstT.Visible=true

    -- Section labels
    dWL.Position=Vector2.new(WX+PAD,WY+WLBL_Y); dWL.Visible=true
    dKL.Position=Vector2.new(WX+PAD,WY+KLBL_Y); dKL.Visible=true

    -- Word list background
    dWBG.Position=Vector2.new(WX+PAD,WY+WORDS_Y); dWBG.Size=Vector2.new(WW-PAD*2,WORDS_H); dWBG.Visible=true
    dWBrd.Position=Vector2.new(WX+PAD,WY+WORDS_Y); dWBrd.Size=Vector2.new(WW-PAD*2,WORDS_H); dWBrd.Visible=true

    -- Scroll buttons
    local scX=WX+WW-PAD-18
    dUBG.Position=Vector2.new(scX,WY+WORDS_Y+4); dUBG.Size=Vector2.new(18,18); dUBG.Visible=true
    dUT.Position=Vector2.new(scX+4,WY+WORDS_Y+6); dUT.Visible=true
    dDBG.Position=Vector2.new(scX,WY+WORDS_Y+WORDS_H-22); dDBG.Size=Vector2.new(18,18); dDBG.Visible=true
    dDT.Position=Vector2.new(scX+4,WY+WORDS_Y+WORDS_H-20); dDT.Visible=true

    -- Word cells
    local cW=math.floor((WW-PAD*2-22-8)/4)
    for i=1,MAX_CELLS do
        local cell=cells[i]; local word=matches[scrollOff+i]
        if word then
            local col=(i-1)%4; local row=math.floor((i-1)/4)
            local px=WX+PAD+4+col*(cW+4); local py=WY+WORDS_Y+4+row*30
            if py+24>WY+WORDS_Y+WORDS_H-4 then
                cell.bg.Visible=false; cell.txt.Visible=false
            else
                local flash=word==flashWord and (now-flashTime)<0.6
                local hover=hov(mx,my,px,py,cW,24)
                cell.bg.Position=Vector2.new(px,py); cell.bg.Size=Vector2.new(cW,24)
                cell.bg.Color=flash and GREEN or (hover and ACCD or SURF2); cell.bg.Visible=true
                cell.txt.Text=word:upper(); cell.txt.Color=flash and BLACK or TXT
                cell.txt.Position=Vector2.new(px+4,py+7); cell.txt.Visible=true
            end
        else
            cell.bg.Visible=false; cell.txt.Visible=false
        end
    end

    -- Keyboard
    for ri,row in ipairs(ROWS) do
        local nk=#row; local kW=math.floor((WW-PAD*2-(nk-1)*4)/nk)
        local tW=nk*kW+(nk-1)*4; local startX=WX+PAD+math.floor((WW-PAD*2-tW)/2)
        local ry=WY+KB_Y+KROW[ri]
        for ci,L in ipairs(row) do
            local kx=startX+(ci-1)*(kW+4); local kd=keys[L]
            local active=chain:find(L,1,true)~=nil
            local hover=hov(mx,my,kx,ry,kW,KH)
            kd.bg.Position=Vector2.new(kx,ry); kd.bg.Size=Vector2.new(kW,KH)
            kd.bg.Color=active and ACC or (hover and SURF or SURF2); kd.bg.Visible=true
            kd.txt.Text=L; kd.txt.Color=active and BLACK or TXT
            kd.txt.Position=Vector2.new(kx+math.floor(kW/2)-4,ry+11); kd.txt.Visible=true
        end
    end
end

local function destroy()
    local all={dCrust,dBrd,dBG,dTBG,dAcc,dTtl,dCBG,dCTx,dChBG,dChL,dChC,dDelBG,dDelT,dRstBG,dRstT,dWL,dKL,dWBG,dWBrd,dUBG,dDBG,dUT,dDT}
    for _,d in ipairs(all) do pcall(function() d:Remove() end) end
    for i=1,MAX_CELLS do pcall(function() cells[i].bg:Remove() end); pcall(function() cells[i].txt:Remove() end) end
    for _,kd in pairs(keys) do pcall(function() kd.bg:Remove() end); pcall(function() kd.txt:Remove() end) end
end

print("[LastLetterHub] Loaded.")
while running do pcall(step); task.wait() end
destroy()
print("[LastLetterHub] Closed.")

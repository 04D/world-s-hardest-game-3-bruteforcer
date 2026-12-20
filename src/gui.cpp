// gui.cpp — Windows GUI for whgbf: run the bruteforcer over resolutions and watch routes over the exact
// Flash hitboxes at that window size.  Plain Win32 + GDI, no dependencies.
#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <windows.h>
#include <windowsx.h>
#include <commctrl.h>
#include <commdlg.h>
#include "bf.hpp"
#include "bf2.hpp"
#include <map>
#include <thread>
#include <mutex>
#include <atomic>
#include <memory>
#include <sstream>
#include <fstream>
#include <algorithm>

using namespace whg;

// ---------------------------------------------------------------- ids
enum {
    ID_DATA = 100, ID_BROWSE, ID_LEVEL, ID_RES, ID_TARGET, ID_THREADS, ID_RUN, ID_STOP, ID_PREVIEW,
    ID_LIST, ID_COPY, ID_CSV, ID_STATUS, ID_SLIDER, ID_PLAY, ID_FIRST, ID_PREV, ID_NEXT, ID_LAST,
    ID_SPEED, ID_FIT, ID_TRAIL, ID_PROBES, ID_INFO, ID_HOVER, ID_MODE, ID_NOCOINS, ID_DEATHS, ID_GAME, ID_QUAL, ID_RESP1,
    ID_TIMER = 1, ID_UITIMER = 2, ID_LBL0 = 300
};
static const UINT WM_APP_RESULT = WM_APP + 1, WM_APP_DONE = WM_APP + 2;

// ---------------------------------------------------------------- state
struct Row {
    Res res; int state = 0;           // 0 queued, 1 running, 2 done, 3 error/cancelled
    BfResult r; Bf2Result r2; std::string err;
    bool deathEnd = false; int parent = -1;   // WHG2: the deathend route of row `parent` (its own row, shown under it)
};
struct App {
    HWND wnd = 0, view = 0, list = 0, slider = 0, status = 0, info = 0, hover = 0;
    HFONT font = 0, mono = 0;
    std::unique_ptr<SwfData> data; std::string dataPath;
    int game = 1;                     // 1 or 2, from the data file
    // batch
    int level = 26, target = 0; bool backwards = false, nocoins = false, deaths = true;
    int quals = 3; bool respawn1 = false; int doorMode = -1, innerThreads = 1;   // World's Hardest Game 2
    bool viewBackwards = false;
    std::vector<Row> rows; std::mutex mx;
    std::vector<char> dirty; bool anyDirty = false;   // rows changed by the workers since the last list update (under mx)
    int colW[4] = {0, 0, 0, 0};                       // current list column widths (only grow while a run is going)
    std::atomic<bool> cancel{false}; std::atomic<int> nextJob{0}, running{0};
    std::vector<std::thread> workers;
    int sortCol = -1; bool sortAsc = true;
    // viewer
    int viewRow = -1;                 // row shown, or -1 for preview
    Res viewRes{550, 400, "550x400"}; int viewLevel = 0;
    std::unique_ptr<Level> lv; BfResult route;
    std::unique_ptr<Level2> lv2; Bf2Result route2;      // World's Hardest Game 2 view
    std::map<std::pair<int, uint32_t>, std::vector<uint8_t>> wallMaps2;   // (quality, door frames) -> wall map
    int sx0 = 0, sy0 = 0, sw = 0, sh = 0;     // stage rectangle in window pixels (WHG2: the whole window)
    std::vector<uint8_t> wallMap;             // sw*sh
    std::vector<uint8_t> enemyMap, drawnMap; int enemyFrameOf = -1;
    std::vector<uint32_t> pix;                // composed image sw*sh
    int frame = 0, frameMax = 0; bool playing = false; int speed = 1;
    bool fit = true, trail = true, probes = true;
    int infoH = 0, statusH = 0, hoverH = 0, infoW = 0, statusW = 0;   // measured text heights at the last layout
    int leftW = 0, splitX0 = 0, splitX1 = 0; bool splitDrag = false;   // left panel width set by the splitter (0 = auto)
    double zoom = 1, panX = 0, panY = 0; bool dragging = false; int dragX = 0, dragY = 0; double dragPX = 0, dragPY = 0;
} A;

static std::string getText(HWND h) { int n = GetWindowTextLengthA(h); std::string s(n, 0); GetWindowTextA(h, &s[0], n + 1); return s; }
static HWND item(int id) { return GetDlgItem(A.wnd, id); }
static std::string exeDir() {
    char p[MAX_PATH]; GetModuleFileNameA(nullptr, p, MAX_PATH);
    std::string s = p; size_t k = s.find_last_of("\\/"); return k == std::string::npos ? "." : s.substr(0, k);
}
static const char *LEGEND = "grey = wall hitbox   dark blue = enemy hitbox tested this frame   light blue = enemy as drawn   "
                            "yellow = coin   green = checkpoint / finish   red = player   dots: probes (magenta = hit)";
static void relayoutIfNeeded();
static void layout();
static void setStatus(const std::string &s) { SetWindowTextA(A.status, s.c_str()); relayoutIfNeeded(); }

// ---------------------------------------------------------------- data
// controls that depend on the game: level count, backwards (WHG1), quality and respawn (WHG2)
static std::vector<int> g_levelIds;   // level combobox index -> level number (WHG 2.1: tutorials are 101..104)
static int gameSel() {                 // Game combobox entry of the loaded data: 0 WHG, 1 WHG2, 2 WHG2.1, 3 WHG3
    if (A.game == 3) return 3;
    if (A.game != 2) return 0;
    return A.data && A.data->title.find("2.1") != std::string::npos ? 2 : 1;
}
static std::string levelLabel(int L) { return A.data ? A.data->levelLabel(L) : std::to_string(L); }
static std::string levelTag(int L) { return L >= 101 ? levelLabel(L) : "L" + levelLabel(L); }   // "L12", "Tutorial 3"
static void applyGame() {
    std::vector<int> ids;
    if (A.data && A.game != 3) ids = A.data->levelIds();
    if (ids.empty()) for (int i = 1; i <= (A.game == 3 ? 5 : A.game == 2 ? 50 : 30); i++) ids.push_back(i);
    HWND cb = item(ID_LEVEL);
    int sel = (int)SendMessageA(cb, CB_GETCURSEL, 0, 0);
    int keep = sel >= 0 && sel < (int)g_levelIds.size() ? g_levelIds[sel] : (sel >= 0 ? sel + 1 : 1);
    g_levelIds = ids;
    SendMessageA(cb, CB_RESETCONTENT, 0, 0);
    int ns = 0;
    for (size_t i = 0; i < ids.size(); i++) {
        SendMessageA(cb, CB_ADDSTRING, 0, (LPARAM)levelLabel(ids[i]).c_str());
        if (ids[i] == keep) ns = (int)i;
    }
    SendMessageA(cb, CB_SETCURSEL, ns, 0);
    SendMessageA(item(ID_GAME), CB_SETCURSEL, gameSel(), 0);
    {   // Mode: Normal / Backwards (WHG1), simplified / exact doors (WHG2)
        HWND md = item(ID_MODE);
        int ms = (int)SendMessageA(md, CB_GETCURSEL, 0, 0);
        static int modeGame = 1;
        if (modeGame != A.game) ms = 0;
        modeGame = A.game;
        SendMessageA(md, CB_RESETCONTENT, 0, 0);
        for (const char *t : A.game == 2 ? std::vector<const char *>{"Simple doors", "Exact doors"} : std::vector<const char *>{"Normal", "Backwards"})
            SendMessageA(md, CB_ADDSTRING, 0, (LPARAM)t);
        SendMessageA(md, CB_SETCURSEL, std::max(0, ms), 0);
    }
    EnableWindow(item(ID_QUAL), A.game == 2);
    EnableWindow(item(ID_RESP1), A.game == 2);
    SetWindowTextA(item(ID_LBL0 + 5), A.game == 2
        ? "WxH, 500h (bars left/right), 501hd (hidden at HIGH), 501hdl (every hidden width, LOW and HIGH), 700w (bars top/bottom); ranges 480-520h, 480-520hdl, 480-520hd/2 (every 2nd). "
          "Inputs: upper case = HIGH quality, lower case = LOW."
        : "WxH, 618h (height), 618hd (hidden), 700w (width); ranges 600-700h, 600-700hd/2. "
          "Target blank = automatic; result is always the optimum.");
    g_resGame = A.game;
    if (A.view) layout();
}
static bool loadDataFile(const std::string &path, bool quiet) {
    try {
        auto d = std::make_unique<SwfData>(loadData(path));
        A.data = std::move(d); A.dataPath = path;
        A.game = A.data->game == 2 ? 2 : 1;
        A.lv.reset(); A.lv2.reset(); A.wallMaps2.clear();
        if (A.wnd) applyGame();
        setStatus("Loaded " + path + "  (" + (A.game != 2 ? std::string("World's Hardest Game") : !A.data->title.empty() ? A.data->title : std::string("World's Hardest Game 2")) + ")");
        return true;
    } catch (std::exception &e) {
        if (!quiet) MessageBoxA(A.wnd, (std::string("Could not load data file:\n") + path + "\n\n" + e.what()).c_str(), "whgbf", MB_ICONERROR);
        setStatus("No data file loaded. Pick whg_data.dat with the ... button.");
        return false;
    }
}

// ---------------------------------------------------------------- results list
static int rowBest(const Row &r) { return A.game == 2 ? r.r2.frame : r.r.frame; }
static std::string rowFrame(const Row &r) {
    if (r.state == 0) return "queued";
    if (r.state == 1) return "running";
    if (r.state == 3) return r.err.empty() ? "stopped" : "error";
    return rowBest(r) >= 0 ? std::to_string(rowBest(r)) : "no route";
}
static std::string rowOrders(const Row &r) {
    if (r.state == 3 && !r.err.empty()) return r.err;
    std::string s;
    if (A.game == 2) {
        const Bf2Result &b = r.r2;
        if (r.state != 2 || b.frame < 0) {
            if (r.state == 2 && b.frameDeathOK >= 0) s = "(finish while touching an enemy: " + std::to_string(b.frameDeathOK) + ")";
            return s;
        }
        s = "LOW on " + std::to_string(b.lowFrames) + " frame" + (b.lowFrames == 1 ? "" : "s");
        if (r.deathEnd) s = "deathend: an enemy hits on the finishing frame, the finish still counts   " + s;
        if (b.deaths) s += ", " + std::to_string(b.deaths) + (b.deaths > 1 ? " deaths" : " death");
        s += "   coins:";
        for (int c : b.order) s += " " + std::to_string(c);
        if (!b.deathEnd && !r.deathEnd && b.frameDeathOK >= 0 && b.frameDeathOK < b.frame) s += "  (finish while touching an enemy: " + std::to_string(b.frameDeathOK) + ")";
        if (b.simpleDoors && b.doorCheck < 0) s += "  (fails with the real doors at frame " + std::to_string(-b.doorCheck) + ")";
        else if (b.simpleDoors) s += "  (simplified doors, checked with the real doors)";
        else if (b.doorCheck < 0) s += "  (exact doors: simplified route failed at frame " + std::to_string(-b.doorCheck) + ")";
        if (b.coinsSearched != b.coinsTotal && !A.nocoins) s = "(tracked " + std::to_string(b.coinsSearched) + "/" + std::to_string(b.coinsTotal) + " coins, route takes all)  " + s;
        return s;
    }
    for (auto &o : r.r.orders) s += (s.empty() ? "[" : "  [") + o + "]";
    if (r.state == 2 && r.r.frame >= 0 && r.r.deaths)
        s = "(" + std::to_string(r.r.deaths) + (r.r.deaths > 1 ? " deaths)  " : " death)  ") + s;
    if (r.state == 2 && r.r.frame >= 0 && r.r.coinsSearched != r.r.coinsTotal && !A.nocoins)
        s = "(searched " + std::to_string(r.r.coinsSearched) + "/" + std::to_string(r.r.coinsTotal) + " coins, route takes all)  " + s;
    if (r.state == 2 && r.r.frameDeathOK >= 0 && (r.r.frame < 0 || r.r.frameDeathOK < r.r.frame))
        s += "  (finish while touching an enemy: " + std::to_string(r.r.frameDeathOK) + ")";
    return s;
}
// widen a column only when a new text needs it (no pass over all rows)
static void listGrow(int c, const std::string &t) {
    int w = ListView_GetStringWidth(A.list, t.c_str()) + 3 * ListView_GetStringWidth(A.list, "MM") / 2;
    if (w > A.colW[c]) { A.colW[c] = w; ListView_SetColumnWidth(A.list, c, w); }
}
static void listSetRow(int li, int ri) {
    const Row &r = A.rows[ri];
    std::string cols[4] = {r.res.label, std::to_string(r.res.W) + " x " + std::to_string(r.res.H), rowFrame(r), rowOrders(r)};
    for (int c = 0; c < 4; c++) { ListView_SetItemText(A.list, li, c, (LPSTR)cols[c].c_str()); listGrow(c, cols[c]); }
}
static int listFind(int ri) {
    LVFINDINFOA fi{}; fi.flags = LVFI_PARAM; fi.lParam = ri;
    return (int)SendMessageA(A.list, LVM_FINDITEMA, (WPARAM)-1, (LPARAM)&fi);
}
// columns as wide as their longest text (the list scrolls sideways when the panel is narrower)
static void listAutosize() {
    for (int c = 0; c < 4; c++) {
        ListView_SetColumnWidth(A.list, c, LVSCW_AUTOSIZE);
        int w1 = ListView_GetColumnWidth(A.list, c);
        ListView_SetColumnWidth(A.list, c, LVSCW_AUTOSIZE_USEHEADER);
        int w2 = ListView_GetColumnWidth(A.list, c);
        A.colW[c] = std::max(w1, w2) + (c == 3 ? 0 : 6);
        ListView_SetColumnWidth(A.list, c, A.colW[c]);
    }
}
static void listRebuild() {
    std::vector<int> order;
    for (size_t i = 0; i < A.rows.size(); i++) {          // each deathend row right under its resolution
        if (A.rows[i].deathEnd) continue;
        order.push_back((int)i);
        for (size_t j = 0; j < A.rows.size(); j++) if (A.rows[j].deathEnd && A.rows[j].parent == (int)i) order.push_back((int)j);
    }
    if (A.sortCol >= 0) {
        auto key = [&](int i) -> std::pair<long, std::string> {
            const Row &r = A.rows[i];
            switch (A.sortCol) {
            case 0: return {0, r.res.label};
            case 1: return {(long)r.res.W * 100000 + r.res.H, ""};
            case 2: return {r.state == 2 && rowBest(r) >= 0 ? rowBest(r) : 1000000 + r.state, ""};
            default: return {0, rowOrders(r)};
            }
        };
        std::stable_sort(order.begin(), order.end(), [&](int a, int b) { return A.sortAsc ? key(a) < key(b) : key(b) < key(a); });
    }
    SendMessageA(A.list, WM_SETREDRAW, FALSE, 0);
    ListView_DeleteAllItems(A.list);
    for (size_t k = 0; k < order.size(); k++) {
        LVITEMA it{}; it.mask = LVIF_TEXT | LVIF_PARAM; it.iItem = (int)k; it.lParam = order[k];
        it.pszText = (LPSTR)A.rows[order[k]].res.label.c_str();
        int li = (int)SendMessageA(A.list, LVM_INSERTITEMA, 0, (LPARAM)&it);
        listSetRow(li, order[k]);
    }
    listAutosize();
    SendMessageA(A.list, WM_SETREDRAW, TRUE, 0);
}

// ---------------------------------------------------------------- batch run
static void lowPriority() { SetThreadPriority(GetCurrentThread(), THREAD_PRIORITY_BELOW_NORMAL); }
static void workerMain() {
    lowPriority();                     // the window stays responsive while every core searches
    for (;;) {
        int i = A.nextJob++;
        Res res;
        {
            std::lock_guard<std::mutex> g(A.mx);
            if (i >= (int)A.rows.size() || A.cancel) break;
            if (A.rows[i].deathEnd) continue;
            A.rows[i].state = 1; res = A.rows[i].res; A.dirty[i] = 1; A.anyDirty = true;
        }
        Row out; out.res = res;
        try {
            if (A.game == 2) {
                Level2 L; L.init(*A.data, A.level, res.W, res.H);
                Opts2 o; o.target = A.target; o.nocoins = A.nocoins; o.deaths = A.deaths; o.quals = A.quals;
                o.respawnCheck1 = A.respawn1; o.quiet = true; o.doorMode = A.doorMode; o.threads = A.innerThreads;
                out.r2 = runBf2Auto(*A.data, A.level, L, o, &A.cancel);
                out.state = out.r2.cancelled ? 3 : 2;
            } else {
                Level L; L.init(*A.data, A.level, res.W, res.H);
                Opts o; o.target = A.target; o.backwards = A.backwards; o.nocoins = A.nocoins; o.deaths = A.deaths;
                out.r = runBfAuto(*A.data, A.level, L, o, &A.cancel);
                out.state = out.r.cancelled ? 3 : 2;
            }
        } catch (std::exception &e) { out.state = 3; out.err = e.what(); }
        {
            std::lock_guard<std::mutex> g(A.mx);
            A.rows[i].r = std::move(out.r); A.rows[i].r2 = std::move(out.r2); A.rows[i].state = out.state; A.rows[i].err = out.err;
            A.dirty[i] = 1; A.anyDirty = true;
        }
        {
            std::lock_guard<std::mutex> g(A.mx);
            if (A.rows[i].state == 2 && A.rows[i].r2.deathEnd && A.rows.size() < A.rows.capacity()) {
                Row d; d.res = A.rows[i].res; d.res.label += " deathend"; d.state = 2; d.deathEnd = true; d.parent = i;
                d.r2 = *A.rows[i].r2.deathEnd;
                A.rows.push_back(std::move(d)); A.dirty.push_back(1); A.anyDirty = true;
            }
        }
    }
    if (--A.running == 0) PostMessageA(A.wnd, WM_APP_DONE, 0, 0);
}
static void stopWorkers() {
    A.cancel = true;
    for (auto &t : A.workers) if (t.joinable()) t.join();
    A.workers.clear();
}
static int curLevel() {
    int i = (int)SendMessageA(item(ID_LEVEL), CB_GETCURSEL, 0, 0);
    return i >= 0 && i < (int)g_levelIds.size() ? g_levelIds[i] : i + 1;
}
static void startRun() {
    if (!A.data) { MessageBoxA(A.wnd, "Load a data file first.", "whgbf", MB_ICONWARNING); return; }
    if (A.running > 0) return;
    stopWorkers();
    std::vector<Res> res;
    try {
        std::istringstream ss(getText(item(ID_RES)));
        std::string tok;
        while (ss >> tok) { auto v = parseRes(tok); res.insert(res.end(), v.begin(), v.end()); }
    } catch (std::exception &e) {
        MessageBoxA(A.wnd, (std::string("Resolution list: ") + e.what() + "\n\nUse WxH, 618h, 618hd, 618hdl (WHG2: all hidden widths), 700w, or ranges like 600-700h or 600-700hd/2 (every 2nd height).").c_str(), "whgbf", MB_ICONWARNING);
        return;
    }
    if (res.empty()) { MessageBoxA(A.wnd, "Enter at least one resolution.", "whgbf", MB_ICONWARNING); return; }
    A.level = curLevel();
    A.target = std::atoi(getText(item(ID_TARGET)).c_str());
    A.backwards = SendMessageA(item(ID_MODE), CB_GETCURSEL, 0, 0) == 1;
    A.nocoins = Button_GetCheck(item(ID_NOCOINS)) == BST_CHECKED;
    A.deaths = Button_GetCheck(item(ID_DEATHS)) == BST_CHECKED;
    { int q = (int)SendMessageA(item(ID_QUAL), CB_GETCURSEL, 0, 0); A.quals = q == 1 ? 2 : q == 2 ? 1 : 3; }
    A.respawn1 = Button_GetCheck(item(ID_RESP1)) == BST_CHECKED;
    A.doorMode = SendMessageA(item(ID_MODE), CB_GETCURSEL, 0, 0) == 1 ? 0 : -1;
    if (A.game == 2) A.backwards = false;
    {
        std::lock_guard<std::mutex> g(A.mx);
        A.rows.clear();
        A.rows.reserve(2 * res.size());   // deathend rows are added while workers run: never reallocate
        for (auto &r : res) { Row w; w.res = r; A.rows.push_back(w); }
        A.dirty.assign(A.rows.size(), 0); A.anyDirty = false;
    }
    listRebuild();
    A.cancel = false; A.nextJob = 0;
    int nth = std::atoi(getText(item(ID_THREADS)).c_str());
    if (nth <= 0) nth = (int)std::max(1u, std::thread::hardware_concurrency());
    const int nthAll = nth;
    nth = std::min<int>(nth, (int)res.size());
    A.innerThreads = std::max(1, nthAll / nth);       // threads left over go into each search (WHG2)
    A.running = nth;
    g_poolThreadInit = lowPriority;
    for (int i = 0; i < nth; i++) A.workers.emplace_back(workerMain);
    SetTimer(A.wnd, ID_UITIMER, 200, nullptr);   // the list is refreshed from here, at most 5 times a second
    EnableWindow(item(ID_RUN), FALSE); EnableWindow(item(ID_STOP), TRUE);
    setStatus("Level " + levelLabel(A.level) + ": running " + std::to_string(res.size()) + " resolution(s) on " + std::to_string(nth) + " thread(s)...");
}
static void updateRunStatus() {
    int done = 0, best = -1; std::string bestLab;
    for (auto &r : A.rows)
        if (r.state >= 2) {
            done++;
            if (r.state == 2 && rowBest(r) >= 0 && (best < 0 || rowBest(r) < best)) { best = rowBest(r); bestLab = r.res.label; }
        }
    std::string s = "Level " + levelLabel(A.level) + ": " + std::to_string(done) + " / " + std::to_string(A.rows.size()) + " done";
    if (best >= 0) s += "   best " + std::to_string(best) + " at " + bestLab;
    if (A.running == 0) s += A.cancel ? "   (stopped)" : "   (finished)";
    if (s != getText(A.status)) setStatus(s);
}
// copy what the workers changed into the list (called by a timer, never once per result: a flood of
// posted messages starves mouse and keyboard input)
static void flushList() {
    std::lock_guard<std::mutex> g(A.mx);
    if (!A.anyDirty) return;
    A.anyDirty = false;
    int shown = ListView_GetItemCount(A.list);
    if (shown != (int)A.rows.size()) listRebuild();      // new deathend rows
    else {
        SendMessageA(A.list, WM_SETREDRAW, FALSE, 0);
        for (size_t i = 0; i < A.rows.size(); i++) {
            if (!A.dirty[i]) continue;
            int li = listFind((int)i);
            if (li >= 0) listSetRow(li, (int)i);
        }
        SendMessageA(A.list, WM_SETREDRAW, TRUE, 0);
        InvalidateRect(A.list, nullptr, FALSE);
    }
    std::fill(A.dirty.begin(), A.dirty.end(), 0);
    updateRunStatus();
}

// ---------------------------------------------------------------- viewer
// World's Hardest Game 2: quality and door frames of the frame being shown
static int viewQ() {
    if (A.game != 2) return 1;
    int t = A.frame;
    if (t >= 1 && t - 1 < (int)A.route2.qual.size() && A.route2.moves[t - 1] != 9) return A.route2.qual[t - 1];
    return 1;
}
static uint32_t viewDoors() {
    if (A.game != 2 || !A.lv2) return 0;
    if (A.frame < (int)A.route2.doors.size()) return A.route2.doors[A.frame];
    uint32_t d = 0;
    for (size_t i = 0; i < A.lv2->doors.size(); i++) d |= 1u << (5 * i);
    return d;
}
static inline int viewAA() { return A.game == 2 && viewQ() == 0 ? 1 : 4; }
static inline int pxOfX(long T) {   // stage twips -> window pixel (as a hitTest probe)
    if (A.game == 2) { int q = viewQ(); return A.lv2->probeX(q, T) / (q ? 4 : 1); }
    return A.lv->probeX(T) / 4;
}
static inline int pxOfY(long T) {
    if (A.game == 2) { int q = viewQ(); return A.lv2->probeY(q, T) / (q ? 4 : 1); }
    return A.lv->probeY(T) / 4;
}
static const std::vector<uint8_t> &wallMap2(int q, uint32_t doors) {
    auto key = std::make_pair(q, doors);
    auto it = A.wallMaps2.find(key);
    if (it != A.wallMaps2.end()) return it->second;
    std::vector<uint8_t> m((size_t)A.sw * A.sh, 0);
    uint8_t df[8];
    for (int i = 0; i < 8; i++) df[i] = (uint8_t)((doors >> (5 * i)) & 31);
    int aa = q ? 4 : 1;
    Quality save = g_q; useQuality(q);
    for (int y = 0; y < A.sh; y++)
        for (int x = 0; x < A.sw; x++) m[(size_t)y * A.sw + x] = A.lv2->wallHitPx(q, aa * x, aa * y, df, df);
    g_q = save;
    if (A.wallMaps2.size() > 64) A.wallMaps2.clear();
    return A.wallMaps2[key] = std::move(m);
}

static void buildWallMap() {
    if (A.game == 2) {
        A.sx0 = A.sy0 = 0; A.sw = A.lv2->root.W; A.sh = A.lv2->root.H;
        A.wallMaps2.clear();
        A.enemyFrameOf = -1;
        return;
    }
    const Root &R = A.lv->root;
    A.sx0 = R.tx; A.sy0 = R.ty;
    A.sw = (int)std::floor(11000.0 * R.kx + 0.5); A.sh = (int)std::floor(8000.0 * R.ky + 0.5);
    A.sw = std::max(1, std::min(A.sw, R.W - A.sx0)); A.sh = std::max(1, std::min(A.sh, R.H - A.sy0));
    A.wallMap.assign((size_t)A.sw * A.sh, 0);
    for (int y = 0; y < A.sh; y++)
        for (int x = 0; x < A.sw; x++) A.wallMap[(size_t)y * A.sw + x] = A.lv->wallsHitPx(4 * (x + A.sx0), 4 * (y + A.sy0));
    A.enemyFrameOf = -1;
}
static void buildEnemyMap(int t) {
    if (A.game == 2) {
        int q = viewQ(), aa = q ? 4 : 1;
        if (A.enemyFrameOf == t * 2 + q) return;
        EnemyFrame ef = A.lv2->enemyFrame(q, t);   // last-drawn edges, gated by the current box (TA)
        A.enemyMap.assign((size_t)A.sw * A.sh, 0);
        Quality save = g_q; useQuality(q);
        for (const ShapeInst &si : ef.inst) {
            int x0 = std::max(0, si.bx0 / aa - 1), x1 = std::min(A.sw - 1, si.bx1 / aa + 1);
            int y0 = std::max(0, si.by0 / aa - 1), y1 = std::min(A.sh - 1, si.by1 / aa + 1);
            for (int y = y0; y <= y1; y++)
                for (int x = x0; x <= x1; x++)
                    if (!A.enemyMap[(size_t)y * A.sw + x] && instHit(si, aa * x, aa * y)) A.enemyMap[(size_t)y * A.sw + x] = 1;
        }
        g_q = save;
        A.drawnMap.assign((size_t)A.sw * A.sh, 0);
        A.enemyFrameOf = t * 2 + q;
        return;
    }
    if (A.enemyFrameOf == t) return;
    EnemyFrame ef = A.lv->enemyFrame(t);
    A.enemyMap.assign((size_t)A.sw * A.sh, 0);
    for (const ShapeInst &si : ef.inst) {
        int x0 = std::max(0, si.bx0 / 4 - A.sx0 - 1), x1 = std::min(A.sw - 1, si.bx1 / 4 - A.sx0 + 1);
        int y0 = std::max(0, si.by0 / 4 - A.sy0 - 1), y1 = std::min(A.sh - 1, si.by1 / 4 - A.sy0 + 1);
        for (int y = y0; y <= y1; y++)
            for (int x = x0; x <= x1; x++)
                if (!A.enemyMap[(size_t)y * A.sw + x] && instHit(si, 4 * (x + A.sx0), 4 * (y + A.sy0))) A.enemyMap[(size_t)y * A.sw + x] = 1;
    }
    // enemies as drawn on this frame (current matrices), for orientation
    A.drawnMap.assign((size_t)A.sw * A.sh, 0);
    std::vector<std::pair<std::string, std::pair<int, DevM>>> v;
    A.lv->enemyInstances(A.lv->stateCache[t], v);
    for (auto &x : v) {
        ShapeInst si; si.shape = x.second.first;
        si.edges = A.lv->cachedEdges(si.shape, x.second.second);
        instBBox(A.data->shapes.at(si.shape), x.second.second, si.bx0, si.bx1, si.by0, si.by1);
        int x0 = std::max(0, si.bx0 / 4 - A.sx0 - 1), x1 = std::min(A.sw - 1, si.bx1 / 4 - A.sx0 + 1);
        int y0 = std::max(0, si.by0 / 4 - A.sy0 - 1), y1 = std::min(A.sh - 1, si.by1 / 4 - A.sy0 + 1);
        for (int y = y0; y <= y1; y++)
            for (int xx = x0; xx <= x1; xx++)
                if (!A.drawnMap[(size_t)y * A.sw + xx] && instHit(si, 4 * (xx + A.sx0), 4 * (y + A.sy0))) A.drawnMap[(size_t)y * A.sw + xx] = 1;
    }
    A.enemyFrameOf = t;
}
static inline uint32_t rgb(int r, int g, int b) { return (uint32_t)((r << 16) | (g << 8) | b); }
static inline uint32_t blend(uint32_t c, uint32_t o, int a) {   // a/255 of o over c
    int r = ((c >> 16) & 255) * (255 - a) / 255 + ((o >> 16) & 255) * a / 255;
    int g = ((c >> 8) & 255) * (255 - a) / 255 + ((o >> 8) & 255) * a / 255;
    int b = (c & 255) * (255 - a) / 255 + (o & 255) * a / 255;
    return rgb(r, g, b);
}
static void putPx(int x, int y, uint32_t c, int a = 255) {
    x -= A.sx0; y -= A.sy0;
    if (x < 0 || y < 0 || x >= A.sw || y >= A.sh) return;
    uint32_t &p = A.pix[(size_t)y * A.sw + x]; p = a >= 255 ? c : blend(p, c, a);
}
static void boxTw(const Box &b, uint32_t col, int fillA, bool outline) {
    int x0 = pxOfX(b.x0), x1 = pxOfX(b.x1), y0 = pxOfY(b.y0), y1 = pxOfY(b.y1);
    for (int y = y0; y <= y1; y++)
        for (int x = x0; x <= x1; x++) {
            bool edge = x == x0 || x == x1 || y == y0 || y == y1;
            if (edge && outline) putPx(x, y, col);
            else if (fillA) putPx(x, y, col, fillA);
        }
}
static void dot(int x, int y, uint32_t c, int r) {
    for (int dy = -r; dy <= r; dy++) for (int dx = -r; dx <= r; dx++) if (dx * dx + dy * dy <= r * r + r) putPx(x + dx, y + dy, c);
}
static void compose2() {
    int t = A.frame, q = viewQ();
    buildEnemyMap(t);
    const std::vector<uint8_t> &wm = wallMap2(q, viewDoors());
    A.wallMap = wm;
    A.pix.assign((size_t)A.sw * A.sh, 0);
    const Root &R = A.lv2->roots[q];
    for (int y = 0; y < A.sh; y++)
        for (int x = 0; x < A.sw; x++) {
            double sx = (x - R.tx) / (R.kx * 20.0), sy = (y - R.ty) / (R.ky * 20.0);
            bool in = sx >= 0 && sy >= 0 && sx < R.SW / 20.0 && sy < R.SH / 20.0;
            bool ck = (((int)std::floor(sx / 25) + (int)std::floor(sy / 25)) & 1) != 0;
            uint32_t c = !in ? rgb(40, 40, 46) : ck ? rgb(248, 247, 255) : rgb(226, 222, 250);
            size_t i = (size_t)y * A.sw + x;
            if (wm[i]) c = rgb(118, 122, 140);
            if (A.enemyMap[i]) c = rgb(30, 55, 220);
            A.pix[i] = c;
        }
    for (size_t i = 0; i < A.lv2->checks.size(); i++)
        boxTw(A.lv2->checks[i], (int)i == A.lv2->finish ? rgb(40, 190, 60) : rgb(120, 200, 120), 60, true);
    Mask held = (t < (int)A.route2.masks.size()) ? A.route2.masks[t] : 0;
    for (size_t c = 0; c < A.lv2->coins.size(); c++) {
        bool got = (int)(held >> c) & 1;
        uint32_t col = A.lv2->coinType[c] == 'N' ? rgb(255, 140, 0) : rgb(255, 205, 0);
        boxTw(A.lv2->coins[c], got ? rgb(170, 160, 90) : col, got ? 0 : 170, true);
    }
    uint32_t dr = viewDoors(), drNext = (t + 1 < (int)A.route2.doors.size()) ? A.route2.doors[t + 1] : dr;
    for (size_t k = 0; k < A.lv2->keys.size(); k++) {
        int d = A.lv2->keyDoor[k];
        bool taken = d >= 0 && (((dr >> (5 * d)) & 31) > 1 || ((drNext >> (5 * d)) & 31) > 1);
        boxTw(A.lv2->keys[k], taken ? rgb(150, 130, 60) : rgb(230, 170, 20), taken ? 0 : 200, true);
    }
    if (t < (int)A.route2.pos.size()) {
        long X = A.route2.pos[t].first, Y = A.route2.pos[t].second;
        const Box &pr = A.lv2->playerRel;
        Box pb{X + pr.x0, X + pr.x1, Y + pr.y0, Y + pr.y1};
        int fadeK = 0;
        for (int k = t; k >= 1 && k - 1 < (int)A.route2.moves.size() && A.route2.moves[k - 1] == 9; k--) fadeK++;
        if (fadeK) boxTw(pb, rgb(220, 20, 20), std::max(10, 70 - fadeK * 60 / 24), false), boxTw(pb, rgb(255, 150, 150), 0, true);
        else boxTw(pb, rgb(220, 20, 20), 70, true);
        if (A.probes) {
            // 8 wall probes (x +-(w/2-3), then +-(w/2-4.5)) and 9 enemy probes (centre, sides, corners)
            double x = X / 20.0, y = Y / 20.0, hw = (pr.x1 - pr.x0) / 40.0, hh = (pr.y1 - pr.y0) / 40.0;
            auto tw = [](double v) { return (long)std::trunc(v * 20.0); };
            uint8_t df[8];
            for (int i = 0; i < 8; i++) df[i] = (uint8_t)((dr >> (5 * i)) & 31);
            int aa = q ? 4 : 1;
            for (double s : {3.0, 4.5}) {
                long P[4][2] = {{tw((x + hw) - s), tw(y)}, {tw((x - hw) + s), tw(y)}, {tw(x), tw((y - hh) + s)}, {tw(x), tw((y + hh) - s)}};
                for (auto &p : P) {
                    int px = pxOfX(p[0]), py = pxOfY(p[1]);
                    Quality save = g_q; useQuality(q);
                    bool h = A.lv2->wallHitPx(q, aa * px, aa * py, df, df);
                    g_q = save;
                    dot(px, py, h ? rgb(255, 0, 200) : rgb(0, 150, 0), 1);
                }
            }
            const double ex[9] = {0, hw, -hw, 0, 0, hw, -hw, hw, -hw}, ey[9] = {0, 0, 0, -hh, hh, hh, hh, -hh, -hh};
            for (int n = 0; n < 9; n++) {
                int px = pxOfX(tw(x + ex[n])), py = pxOfY(tw(y + ey[n]));
                bool h = px >= 0 && py >= 0 && px < A.sw && py < A.sh && A.enemyMap[(size_t)py * A.sw + px];
                putPx(px, py, h ? rgb(255, 0, 200) : rgb(255, 255, 255));
            }
        }
    }
}
static void compose() {
    if (A.game == 2) { if (A.lv2) compose2(); return; }
    if (!A.lv) return;
    int t = A.frame;
    buildEnemyMap(t);
    A.pix.assign((size_t)A.sw * A.sh, 0);
    // stage background: Flash checkerboard look, 25 px squares
    for (int y = 0; y < A.sh; y++)
        for (int x = 0; x < A.sw; x++) {
            double sx = x / (A.lv->root.kx * 20.0), sy = y / (A.lv->root.ky * 20.0);
            bool ck = (((int)(sx / 25) + (int)(sy / 25)) & 1) != 0;
            uint32_t c = ck ? rgb(248, 247, 255) : rgb(226, 222, 250);
            size_t i = (size_t)y * A.sw + x;
            if (A.wallMap[i]) c = rgb(118, 122, 140);
            if (A.drawnMap[i]) c = rgb(170, 185, 255);
            if (A.enemyMap[i]) c = rgb(30, 55, 220);
            A.pix[i] = c;
        }
    // checkpoints (last one = finish), coins
    for (size_t i = 0; i < A.lv->checks.size(); i++)
        boxTw(A.lv->checks[i], i + 1 == A.lv->checks.size() ? rgb(40, 190, 60) : rgb(120, 200, 120), 60, true);
    Mask held = (!A.route.masks.empty() && t < (int)A.route.masks.size()) ? A.route.masks[t] : 0;
    for (size_t c = 0; c < A.lv->coins.size(); c++) {
        bool got = (int)(held >> c) & 1;
        boxTw(A.lv->coins[c], got ? rgb(170, 160, 90) : rgb(255, 205, 0), got ? 0 : 170, true);
    }
    // route trail and player
    if (!A.route.pos.empty()) {
        // the trail is drawn on screen in WM_PAINT so it stays visible at any zoom
        if (t < (int)A.route.pos.size()) {
            long X = A.route.pos[t].first, Y = A.route.pos[t].second;
            Box pb{X + A.lv->playerRel.x0, X + A.lv->playerRel.x1, Y + A.lv->playerRel.y0, Y + A.lv->playerRel.y1};
            // while fading after a death the player is drawn fainter (alpha 100 -> 0 over 25 frames)
            int fadeK = 0;
            for (int k = t; k >= 1 && k - 1 < (int)A.route.moves.size() && A.route.moves[k - 1] == 9; k--) fadeK++;
            if (fadeK) boxTw(pb, rgb(220, 20, 20), std::max(10, 70 - fadeK * 60 / 25), false), boxTw(pb, rgb(255, 150, 150), 0, true);
            else boxTw(pb, rgb(220, 20, 20), 70, true);
            if (A.probes) {
                // wall probes (+-6 px), enemy probes (centre and +-9 px); green = clear, magenta = hit
                const long w[4][2] = {{120, 0}, {-120, 0}, {0, -120}, {0, 120}};
                for (auto &d : w) {
                    int px = pxOfX(X + d[0]), py = pxOfY(Y + d[1]);
                    bool h = A.lv->wallsHitPx(4 * px, 4 * py);
                    dot(px, py, h ? rgb(255, 0, 200) : rgb(0, 150, 0), 1);
                }
                const long e[5][2] = {{0, 0}, {180, 0}, {-180, 0}, {0, -180}, {0, 180}};
                for (auto &d : e) {
                    int px = pxOfX(X + d[0]), py = pxOfY(Y + d[1]);
                    size_t i = (size_t)(py - A.sy0) * A.sw + (px - A.sx0);
                    bool h = px >= A.sx0 && py >= A.sy0 && px - A.sx0 < A.sw && py - A.sy0 < A.sh && A.enemyMap[i];
                    putPx(px, py, h ? rgb(255, 0, 200) : rgb(255, 255, 255));
                }
            }
        }
    }
}
static bool haveView() { return A.game == 2 ? (bool)A.lv2 : (bool)A.lv; }
static void updateInfo() {
    std::ostringstream s;
    if (!haveView()) { SetWindowTextA(A.info, "Select a result, or press Preview to look at a resolution."); return; }
    if (A.game == 2) {
        int q = viewQ();
        s << (gameSel() == 2 ? "WHG2.1 " : "WHG2 ") << levelTag(A.viewLevel) << "  " << A.viewRes.label << " (" << A.viewRes.W << "x" << A.viewRes.H << ")"
          << (A.lv2->roots[q].hidden ? "  stretched" : "") << "   frame " << A.frame << " / " << A.frameMax
          << "   quality " << (q ? "HIGH" : "LOW");
        if (A.frame < (int)A.route2.pos.size()) {
            auto p = A.route2.pos[A.frame];
            s << "   player (" << p.first / 20.0 << ", " << p.second / 20.0 << ")";
            if (A.frame > 0 && A.frame - 1 < (int)A.route2.moves.size())
                s << (A.route2.moves[A.frame - 1] == 9 ? "   dead (fading)" : (std::string("   input ") + moveName(A.route2.moves[A.frame - 1])).c_str());
            if (A.frame < (int)A.route2.coins.size()) s << "   coins " << A.route2.coins[A.frame] << "/" << A.data->coinsFor(A.viewLevel);
            uint32_t d = viewDoors();
            for (size_t i = 0; i < A.lv2->doors.size(); i++) s << "   door" << i + 1 << " " << ((d >> (5 * i)) & 31) << "/26";
        } else if (A.viewRow >= 0) s << "   no route";
        SetWindowTextA(A.info, s.str().c_str()); relayoutIfNeeded();
        return;
    }
    s << "L" << A.viewLevel << "  " << A.viewRes.label << " (" << A.viewRes.W << "x" << A.viewRes.H << ")"
      << (A.lv->root.hidden ? "  hidden" : "") << "   frame " << A.frame << " / " << A.frameMax;
    if (!A.route.pos.empty() && A.frame < (int)A.route.pos.size()) {
        auto p = A.route.pos[A.frame];
        s << "   player (" << p.first / 20.0 << ", " << p.second / 20.0 << ")";
        if (A.frame > 0 && A.frame - 1 < (int)A.route.moves.size())
            s << (A.route.moves[A.frame - 1] == 9 ? "   dead (fading)" : (std::string("   input ") + moveName(A.route.moves[A.frame - 1])).c_str());
        int n = popcnt(A.route.masks[A.frame]);
        s << "   coins " << n << "/" << A.data->coinsFor(A.viewLevel);
    } else if (A.viewRow >= 0) s << "   no route";
    SetWindowTextA(A.info, s.str().c_str()); relayoutIfNeeded();
}
static void setFrame(int f) {
    A.frame = std::max(0, std::min(f, A.frameMax));
    SendMessageA(A.slider, TBM_SETPOS, TRUE, A.frame);
    compose(); updateInfo();
    InvalidateRect(A.view, nullptr, FALSE);
}
static void fitView() {
    RECT rc; GetClientRect(A.view, &rc);
    double zx = (rc.right - 8) / (double)A.sw, zy = (rc.bottom - 8) / (double)A.sh;
    A.zoom = std::max(0.05, std::min(zx, zy));
    A.panX = (rc.right - A.sw * A.zoom) / 2; A.panY = (rc.bottom - A.sh * A.zoom) / 2;
}
static void openView2(int level, const Res &res, const Bf2Result *route, int row) {
    HCURSOR old = SetCursor(LoadCursor(nullptr, IDC_WAIT));
    try {
        A.lv2 = std::make_unique<Level2>(); A.lv2->init(*A.data, level, res.W, res.H);
    } catch (std::exception &e) {
        A.lv2.reset(); SetCursor(old);
        MessageBoxA(A.wnd, e.what(), "whgbf", MB_ICONERROR); return;
    }
    A.viewLevel = level; A.viewRes = res; A.viewRow = row;
    A.route2 = route ? *route : Bf2Result();
    buildWallMap();
    bool hasRoute = A.route2.frame >= 0 && !A.route2.pos.empty();
    A.frameMax = hasRoute ? (int)A.route2.pos.size() - 1 : 400;
    if (!hasRoute) {
        A.route2 = Bf2Result();
        A.route2.pos = {A.lv2->checkPos.front()}; A.route2.masks = {0}; A.route2.coins = {0};
        uint32_t d = 0;
        for (size_t i = 0; i < A.lv2->doors.size(); i++) d |= 1u << (5 * i);
        A.route2.doors = {d};
    }
    SendMessageA(A.slider, TBM_SETRANGEMAX, TRUE, A.frameMax);
    A.playing = false; SetWindowTextA(item(ID_PLAY), "Play");
    if (A.fit) fitView();
    setFrame(hasRoute ? A.frameMax : 0);
    SetCursor(old);
}
static void openView(int level, const Res &res, const BfResult *route, int row) {
    if (!A.data) return;
    HCURSOR old = SetCursor(LoadCursor(nullptr, IDC_WAIT));
    try {
        A.lv = std::make_unique<Level>(); A.lv->init(*A.data, level, res.W, res.H);
    } catch (std::exception &e) {
        A.lv.reset(); SetCursor(old);
        MessageBoxA(A.wnd, e.what(), "whgbf", MB_ICONERROR); return;
    }
    A.viewLevel = level; A.viewRes = res; A.viewRow = row;
    A.route = route ? *route : BfResult();
    buildWallMap();
    bool hasRoute = !A.route.pos.empty();
    A.frameMax = hasRoute ? (int)A.route.pos.size() - 1 : 400;
    if (!hasRoute) {   // show the start position
        auto sp = A.viewBackwards ? A.lv->checkPos.back() : A.lv->checkPos.front();
        A.route.pos = {sp}; A.route.masks = {0};
    }
    SendMessageA(A.slider, TBM_SETRANGEMAX, TRUE, A.frameMax);
    A.playing = false; SetWindowTextA(item(ID_PLAY), "Play");
    if (A.fit) fitView();
    setFrame(hasRoute ? A.frameMax : 0);
    SetCursor(old);
}

static LRESULT CALLBACK ViewProc(HWND h, UINT m, WPARAM w, LPARAM l) {
    switch (m) {
    case WM_PAINT: {
        PAINTSTRUCT ps; HDC dc = BeginPaint(h, &ps);
        RECT rc; GetClientRect(h, &rc);
        HDC mem = CreateCompatibleDC(dc);
        HBITMAP bm = CreateCompatibleBitmap(dc, rc.right, rc.bottom);
        HGDIOBJ ob = SelectObject(mem, bm);
        HBRUSH bg = CreateSolidBrush(RGB(24, 24, 28)); FillRect(mem, &rc, bg); DeleteObject(bg);
        if (haveView() && !A.pix.empty()) {
            BITMAPINFO bi{}; bi.bmiHeader.biSize = sizeof(bi.bmiHeader);
            bi.bmiHeader.biWidth = A.sw; bi.bmiHeader.biHeight = -A.sh; bi.bmiHeader.biPlanes = 1;
            bi.bmiHeader.biBitCount = 32; bi.bmiHeader.biCompression = BI_RGB;
            SetStretchBltMode(mem, A.zoom >= 1 ? COLORONCOLOR : HALFTONE);
            SetBrushOrgEx(mem, 0, 0, nullptr);
            StretchDIBits(mem, (int)std::lround(A.panX), (int)std::lround(A.panY), (int)std::lround(A.sw * A.zoom), (int)std::lround(A.sh * A.zoom),
                          0, 0, A.sw, A.sh, A.pix.data(), &bi, DIB_RGB_COLORS, SRCCOPY);
            // route trail: whole route faint, the part already travelled bright, one dot per frame
            const auto &RP = A.game == 2 ? A.route2.pos : A.route.pos;
            int n = (int)RP.size();
            if (A.trail && n > 1) {
                std::vector<POINT> pts(n);
                for (int k = 0; k < n; k++) {
                    pts[k].x = (LONG)std::lround(A.panX + (pxOfX(RP[k].first) - A.sx0 + 0.5) * A.zoom);
                    pts[k].y = (LONG)std::lround(A.panY + (pxOfY(RP[k].second) - A.sy0 + 0.5) * A.zoom);
                }
                int t = std::min(A.frame, n - 1);
                HPEN future = CreatePen(PS_SOLID, 1, RGB(235, 150, 150));
                HPEN past = CreatePen(PS_SOLID, std::max(2, (int)std::lround(A.zoom * 0.6)), RGB(225, 30, 30));
                HGDIOBJ op = SelectObject(mem, future);
                Polyline(mem, pts.data() + t, n - t);
                SelectObject(mem, past);
                Polyline(mem, pts.data(), t + 1);
                if (A.zoom >= 2) {
                    HBRUSH dotb = CreateSolidBrush(RGB(150, 0, 0));
                    HGDIOBJ ob2 = SelectObject(mem, dotb);
                    SelectObject(mem, GetStockObject(NULL_PEN));
                    int r = std::max(2, (int)std::lround(A.zoom * 0.5));
                    for (int k = 0; k <= t; k++) Ellipse(mem, pts[k].x - r, pts[k].y - r, pts[k].x + r + 1, pts[k].y + r + 1);
                    SelectObject(mem, ob2); DeleteObject(dotb);
                }
                SelectObject(mem, op); DeleteObject(future); DeleteObject(past);
            }
        } else {
            SetTextColor(mem, RGB(200, 200, 200)); SetBkMode(mem, TRANSPARENT);
            SelectObject(mem, A.font);
            DrawTextA(mem, "Run a search and click a result, or press Preview.", -1, &rc, DT_CENTER | DT_VCENTER | DT_SINGLELINE);
        }
        BitBlt(dc, 0, 0, rc.right, rc.bottom, mem, 0, 0, SRCCOPY);
        SelectObject(mem, ob); DeleteObject(bm); DeleteDC(mem);
        EndPaint(h, &ps);
        return 0;
    }
    case WM_ERASEBKGND: return 1;
    case WM_SIZE: if (haveView() && A.fit) fitView(); InvalidateRect(h, nullptr, FALSE); return 0;
    case WM_MOUSEWHEEL: {
        if (!haveView()) return 0;
        POINT p{GET_X_LPARAM(l), GET_Y_LPARAM(l)}; ScreenToClient(h, &p);
        double f = GET_WHEEL_DELTA_WPARAM(w) > 0 ? 1.25 : 0.8;
        double nz = std::max(0.05, std::min(64.0, A.zoom * f));
        A.panX = p.x - (p.x - A.panX) * nz / A.zoom; A.panY = p.y - (p.y - A.panY) * nz / A.zoom;
        A.zoom = nz; A.fit = false; Button_SetCheck(item(ID_FIT), BST_UNCHECKED);
        InvalidateRect(h, nullptr, FALSE);
        return 0;
    }
    case WM_LBUTTONDOWN:
        SetFocus(h); SetCapture(h); A.dragging = true; A.dragX = GET_X_LPARAM(l); A.dragY = GET_Y_LPARAM(l);
        A.dragPX = A.panX; A.dragPY = A.panY; return 0;
    case WM_LBUTTONUP: ReleaseCapture(); A.dragging = false; return 0;
    case WM_MOUSEMOVE: {
        int x = GET_X_LPARAM(l), y = GET_Y_LPARAM(l);
        if (A.dragging) {
            A.panX = A.dragPX + (x - A.dragX); A.panY = A.dragPY + (y - A.dragY);
            A.fit = false; Button_SetCheck(item(ID_FIT), BST_UNCHECKED);
            InvalidateRect(h, nullptr, FALSE);
        }
        if (haveView()) {
            int wx = (int)std::floor((x - A.panX) / A.zoom), wy = (int)std::floor((y - A.panY) / A.zoom);
            std::ostringstream s;
            if (wx >= 0 && wy >= 0 && wx < A.sw && wy < A.sh) {
                int n = wx + A.sx0, mm = wy + A.sy0;
                size_t i = (size_t)wy * A.sw + wx;
                s.setf(std::ios::fixed); s.precision(2);
                const Root &RR = A.game == 2 ? A.lv2->roots[viewQ()] : A.lv->root;
                s << "window pixel (" << n << ", " << mm << ")   stage ~(" << (n - RR.tx) / RR.ax() << ", "
                  << (mm - RR.ty) / RR.ay() << ")   wall " << (A.wallMap.size() > i && A.wallMap[i] ? "HIT" : "-")
                  << "   enemy " << (A.enemyMap.size() > i && A.enemyMap[i] ? "HIT" : "-");
            }
            if (s.str().empty()) s << LEGEND;
            SetWindowTextA(A.hover, s.str().c_str()); relayoutIfNeeded();
        }
        return 0;
    }
    case WM_KEYDOWN:
        if (w == VK_LEFT) setFrame(A.frame - 1);
        else if (w == VK_RIGHT) setFrame(A.frame + 1);
        else if (w == VK_HOME) setFrame(0);
        else if (w == VK_END) setFrame(A.frameMax);
        else if (w == VK_SPACE) SendMessageA(A.wnd, WM_COMMAND, ID_PLAY, 0);
        return 0;
    case WM_GETDLGCODE: return DLGC_WANTARROWS | DLGC_WANTCHARS;
    }
    return DefWindowProcA(h, m, w, l);
}

// ---------------------------------------------------------------- layout
static HWND mk(const char *cls, const char *txt, DWORD style, int id, DWORD ex = 0) {
    HWND h = CreateWindowExA(ex, cls, txt, WS_CHILD | WS_VISIBLE | style, 0, 0, 10, 10, A.wnd, (HMENU)(INT_PTR)id, GetModuleHandle(nullptr), nullptr);
    SendMessageA(h, WM_SETFONT, (WPARAM)A.font, TRUE);
    return h;
}
static int S(int v) { static int dpi = 0; if (!dpi) { HDC d = GetDC(nullptr); dpi = GetDeviceCaps(d, LOGPIXELSY); ReleaseDC(nullptr, d); } return MulDiv(v, dpi, 96); }
// text measuring with the dialog font, so every label is sized to its text (Wine's Tahoma and Windows' Segoe UI
// differ in width, and DPI scaling changes both)
static int textW(const std::string &t) {
    HDC dc = GetDC(A.wnd); HGDIOBJ old = SelectObject(dc, A.font);
    SIZE sz{}; GetTextExtentPoint32A(dc, t.c_str(), (int)t.size(), &sz);
    SelectObject(dc, old); ReleaseDC(A.wnd, dc);
    return sz.cx;
}
static int textH(const std::string &t, int w) {   // height of t word-wrapped to width w
    HDC dc = GetDC(A.wnd); HGDIOBJ old = SelectObject(dc, A.font);
    RECT r{0, 0, std::max(1, w), 0};
    DrawTextA(dc, t.empty() ? "Ag" : t.c_str(), -1, &r, DT_CALCRECT | DT_WORDBREAK | DT_NOPREFIX | DT_EDITCONTROL);
    SelectObject(dc, old); ReleaseDC(A.wnd, dc);
    return r.bottom - r.top;
}
static int chkW(int id) { return textW(getText(item(id))) + S(26); }   // check box: box + gap + text
static void layout() {
    RECT rc; GetClientRect(A.wnd, &rc);
    int W = rc.right, H = rc.bottom, m = S(8), rh = S(24), y = m, gap = S(6);
    auto put = [&](int id, int x, int yy, int w, int h) { MoveWindow(item(id), x, yy, w, h, TRUE); };
    int lineH = textH("Ag", S(1000));
    // label column and left panel width from the texts
    int lab = 0;
    for (int i : {7, 0, 1, 2, 6, 8}) lab = std::max(lab, textW(getText(item(ID_LBL0 + i))));
    lab += S(12);
    int thrL = textW(getText(item(ID_LBL0 + 3))) + S(8), tgtL = textW(getText(item(ID_LBL0 + 4))) + S(8);
    int modeW = S(110), qualW = textW("LOW and HIGH (q)") + S(36);
    int lw = S(420);
    lw = std::max(lw, lab + modeW + gap + chkW(ID_NOCOINS) + gap + chkW(ID_DEATHS));
    lw = std::max(lw, lab + qualW + gap + chkW(ID_RESP1));
    lw = std::max(lw, lab + S(70) + gap + thrL + S(44) + gap + tgtL + S(60));
    const int lwMin = lw;
    lw = std::min(lw, std::max(S(420), W / 2));
    // the view keeps room for its control row (buttons, speed, check boxes)
    int ctlRowW = 4 * (S(34) + 2) + S(60) + 2 + gap + textW("1x (40 fps)") + S(34) + gap;
    for (int id : {ID_FIT, ID_TRAIL, ID_PROBES}) ctlRowW += chkW(id) + gap;
    if (A.leftW > 0) lw = std::max(lwMin, std::min(A.leftW, W - 3 * m - ctlRowW));   // dragged by the splitter
    int lx = m;
    A.splitX0 = lx + lw; A.splitX1 = lx + lw + m;
    put(ID_LBL0 + 7, lx, y + S(3), lab, rh); put(ID_GAME, lx + lab, y, lw - lab, S(200)); y += rh + gap;
    put(ID_LBL0 + 0, lx, y + S(3), lab, rh); put(ID_DATA, lx + lab, y, lw - lab - S(34), rh); put(ID_BROWSE, lx + lw - S(30), y, S(30), rh); y += rh + gap;
    {
        int x = lx + lab;
        put(ID_LBL0 + 1, lx, y + S(3), lab, rh); put(ID_LEVEL, x, y, S(70), S(400)); x += S(70) + gap * 2;
        put(ID_LBL0 + 3, x, y + S(3), thrL, rh); x += thrL; put(ID_THREADS, x, y, S(44), rh); x += S(44) + gap * 2;
        put(ID_LBL0 + 4, x, y + S(3), tgtL, rh); x += tgtL; put(ID_TARGET, x, y, std::max(S(40), lx + lw - x), rh);
    }
    y += rh + gap;
    put(ID_LBL0 + 2, lx, y + S(3), lab, rh); put(ID_RES, lx + lab, y, lw - lab, rh); y += rh + gap;
    {
        int x = lx + lab;
        put(ID_LBL0 + 6, lx, y + S(3), lab, rh); put(ID_MODE, x, y, modeW, S(200)); x += modeW + gap;
        int c1 = chkW(ID_NOCOINS); put(ID_NOCOINS, x, y, c1, rh); x += c1 + gap;
        put(ID_DEATHS, x, y, std::max(chkW(ID_DEATHS), lx + lw - x), rh);
    }
    y += rh + gap;
    {
        int x = lx + lab;
        put(ID_LBL0 + 8, lx, y + S(3), lab, rh); put(ID_QUAL, x, y, qualW, S(200)); x += qualW + gap;
        put(ID_RESP1, x, y, std::max(chkW(ID_RESP1), lx + lw - x), rh);
    }
    y += rh + gap;
    int helpH = textH(getText(item(ID_LBL0 + 5)), lw);
    put(ID_LBL0 + 5, lx, y, lw, helpH); y += helpH + gap;
    int bw = (lw - 2 * gap) / 3;
    put(ID_RUN, lx, y, bw, S(28)); put(ID_STOP, lx + bw + gap, y, bw, S(28)); put(ID_PREVIEW, lx + 2 * (bw + gap), y, bw, S(28)); y += S(28) + gap;
    int stH = std::max({2 * lineH, textH(getText(A.status), lw), A.statusW == lw ? A.statusH : 0});
    put(ID_STATUS, lx, y, lw, stH); y += stH + gap;
    int listH = std::max(S(60), H - y - m - S(28) - gap);
    put(ID_LIST, lx, y, lw, listH); y += listH + gap;
    int bw2 = (lw - gap) / 2;
    put(ID_COPY, lx, y, bw2, S(28)); put(ID_CSV, lx + bw2 + gap, y, bw2, S(28));
    // right side
    int vx = lx + lw + m, vw = W - vx - m, vy = m;
    // info and legend change every frame / mouse move: reserve 2 lines and only ever grow, so the view does not jump
    int infoH = std::max({2 * lineH, textH(getText(A.info), vw), A.infoW == vw ? A.infoH : 0});
    put(ID_INFO, vx, vy, vw, infoH); vy += infoH + S(2);
    int ctlH = S(30), hovH = std::max({2 * lineH, textH(LEGEND, vw), textH(getText(A.hover), vw), A.infoW == vw ? A.hoverH : 0});
    int b = S(34), spW = textW("1x (40 fps)") + S(34);
    int rowW = 4 * (b + 2) + S(60) + 2 + gap + spW + gap;
    for (int id : {ID_FIT, ID_TRAIL, ID_PROBES}) rowW += chkW(id) + gap;
    bool sliderRow = vw - rowW < S(150);           // not enough room: the frame slider gets its own row
    int vh = H - vy - m - ctlH - hovH - 2 * gap - (sliderRow ? ctlH + gap : 0);
    MoveWindow(A.view, vx, vy, vw, std::max(10, vh), TRUE); vy += vh + gap;
    put(ID_HOVER, vx, vy, vw, hovH); vy += hovH + gap;
    if (sliderRow) { put(ID_SLIDER, vx, vy, vw, ctlH); vy += ctlH + gap; }
    int x = vx;
    put(ID_FIRST, x, vy, b, ctlH); x += b + 2; put(ID_PREV, x, vy, b, ctlH); x += b + 2;
    put(ID_PLAY, x, vy, S(60), ctlH); x += S(60) + 2; put(ID_NEXT, x, vy, b, ctlH); x += b + 2; put(ID_LAST, x, vy, b, ctlH); x += b + gap;
    put(ID_SPEED, x, vy + S(2), spW, S(200)); x += spW + gap;
    for (int id : {ID_FIT, ID_TRAIL, ID_PROBES}) { int cw = chkW(id); put(id, x, vy, cw, ctlH); x += cw + gap; }
    if (!sliderRow) put(ID_SLIDER, x, vy, vx + vw - x, ctlH);
    A.infoH = infoH; A.statusH = stH; A.hoverH = hovH; A.infoW = vw; A.statusW = lw;
    RedrawWindow(A.wnd, nullptr, nullptr, RDW_INVALIDATE | RDW_ERASE | RDW_ALLCHILDREN);   // repaint the gaps moved controls leave
}
// re-layout when a wrapping text needs a different number of lines
static void relayoutIfNeeded() {
    if (!A.wnd || !A.status || !A.info || !A.hover || !A.view) return;
    RECT rc; GetClientRect(A.wnd, &rc);
    int lw = 0; { RECT r; GetWindowRect(A.status, &r); lw = r.right - r.left; }
    int vw = 0; { RECT r; GetWindowRect(A.info, &r); vw = r.right - r.left; }
    int lineH = textH("Ag", S(1000));
    int stH = std::max(2 * lineH, textH(getText(A.status), lw));
    int infoH = std::max(lineH, textH(getText(A.info), vw));
    int hovH = std::max(textH(LEGEND, vw), textH(getText(A.hover), vw));
    if (stH > A.statusH || infoH > A.infoH || hovH > A.hoverH) layout();
}

static void copyText(const std::string &s) {
    if (!OpenClipboard(A.wnd)) return;
    EmptyClipboard();
    HGLOBAL g = GlobalAlloc(GMEM_MOVEABLE, s.size() + 1);
    memcpy(GlobalLock(g), s.c_str(), s.size() + 1); GlobalUnlock(g);
    SetClipboardData(CF_TEXT, g); CloseClipboard();
}
static int selectedRow() {
    int li = ListView_GetNextItem(A.list, -1, LVNI_SELECTED);
    if (li < 0) return -1;
    LVITEMA it{}; it.mask = LVIF_PARAM; it.iItem = li; SendMessageA(A.list, LVM_GETITEMA, 0, (LPARAM)&it);
    return (int)it.lParam;
}
static void exportCsv() {
    char fn[MAX_PATH] = "whgbf_results.csv";
    OPENFILENAMEA of{}; of.lStructSize = sizeof(of); of.hwndOwner = A.wnd; of.lpstrFilter = "CSV\0*.csv\0All files\0*.*\0";
    of.lpstrFile = fn; of.nMaxFile = MAX_PATH; of.Flags = OFN_OVERWRITEPROMPT; of.lpstrDefExt = "csv";
    if (!GetSaveFileNameA(&of)) return;
    std::ofstream f(fn);
    f << "level,label,window_w,window_h,hidden,best_frame,coin_orders,inputs\n";
    std::lock_guard<std::mutex> g(A.mx);
    for (auto &r : A.rows) {
        if (A.game == 2) {
            Root R = makeRoot(r.res.W, r.res.H, 14000, 10000, 4);
            f << A.level << "," << r.res.label << "," << r.res.W << "," << r.res.H << "," << (R.hidden ? 1 : 0) << ","
              << (r.state == 2 && r.r2.frame >= 0 ? std::to_string(r.r2.frame) : rowFrame(r)) << ",\"" << rowOrders(r) << "\",\"" << r.r2.inputs << "\"\n";
            continue;
        }
        Root R = makeRoot(r.res.W, r.res.H);
        f << A.level << "," << r.res.label << "," << r.res.W << "," << r.res.H << "," << (R.hidden ? 1 : 0) << ","
          << (r.state == 2 && r.r.frame >= 0 ? std::to_string(r.r.frame) : rowFrame(r)) << ",\"" << rowOrders(r) << "\",\"" << r.r.inputs << "\"\n";
    }
    setStatus(std::string("Saved ") + fn);
}

static LRESULT CALLBACK WndProc(HWND h, UINT m, WPARAM w, LPARAM l) {
    switch (m) {
    case WM_CREATE: {
        A.wnd = h;
        NONCLIENTMETRICSA nm{}; nm.cbSize = sizeof(nm);
        SystemParametersInfoA(SPI_GETNONCLIENTMETRICS, sizeof(nm), &nm, 0);
        A.font = CreateFontIndirectA(&nm.lfMessageFont);
        const char *labels[] = {"Data file", "Level", "Resolutions", "Threads", "Target", "", "Mode", "Game", "Quality"};
        for (int i = 0; i < 9; i++) mk("STATIC", labels[i], 0, ID_LBL0 + i);
        HWND gm = mk("COMBOBOX", "", CBS_DROPDOWNLIST, ID_GAME);
        SendMessageA(gm, CB_ADDSTRING, 0, (LPARAM)"World's Hardest Game"); SendMessageA(gm, CB_ADDSTRING, 0, (LPARAM)"World's Hardest Game 2");
        SendMessageA(gm, CB_ADDSTRING, 0, (LPARAM)"World's Hardest Game 2.1");
        SendMessageA(gm, CB_ADDSTRING, 0, (LPARAM)"World's Hardest Game 3");
        SendMessageA(gm, CB_SETCURSEL, 0, 0);
        HWND qc = mk("COMBOBOX", "", CBS_DROPDOWNLIST, ID_QUAL);
        for (const char *t : {"LOW and HIGH (q)", "HIGH only", "LOW only"}) SendMessageA(qc, CB_ADDSTRING, 0, (LPARAM)t);
        SendMessageA(qc, CB_SETCURSEL, 0, 0);
        mk("BUTTON", "Respawn on check1 (TAS mod)", BS_AUTOCHECKBOX, ID_RESP1);
        HWND md = mk("COMBOBOX", "", CBS_DROPDOWNLIST, ID_MODE);
        SendMessageA(md, CB_ADDSTRING, 0, (LPARAM)"Normal"); SendMessageA(md, CB_ADDSTRING, 0, (LPARAM)"Backwards");
        SendMessageA(md, CB_SETCURSEL, 0, 0);
        mk("BUTTON", "No coins", BS_AUTOCHECKBOX, ID_NOCOINS);
        mk("BUTTON", "Allow deaths", BS_AUTOCHECKBOX, ID_DEATHS); Button_SetCheck(item(ID_DEATHS), BST_CHECKED);
        SetWindowTextA(item(ID_LBL0 + 5), "WxH, 618h (height), 618hd (hidden), 700w (width); ranges 600-700h, 600-700hd/2. "
                                          "Target blank = automatic; result is always the optimum.");
        mk("EDIT", "", WS_BORDER | ES_AUTOHSCROLL, ID_DATA);
        mk("BUTTON", "...", BS_PUSHBUTTON, ID_BROWSE);
        HWND cb = mk("COMBOBOX", "", CBS_DROPDOWNLIST | WS_VSCROLL, ID_LEVEL);
        for (int i = 1; i <= 30; i++) SendMessageA(cb, CB_ADDSTRING, 0, (LPARAM)std::to_string(i).c_str());
        SendMessageA(cb, CB_SETCURSEL, 25, 0);
        mk("EDIT", std::to_string(std::max(1u, std::thread::hardware_concurrency())).c_str(), WS_BORDER | ES_NUMBER, ID_THREADS);
        mk("EDIT", "", WS_BORDER | ES_NUMBER, ID_TARGET);
        mk("EDIT", "484hd 444h 402h 700x498", WS_BORDER | ES_AUTOHSCROLL, ID_RES);
        mk("BUTTON", "Run", BS_DEFPUSHBUTTON, ID_RUN);
        mk("BUTTON", "Stop", BS_PUSHBUTTON | WS_DISABLED, ID_STOP);
        mk("BUTTON", "Preview", BS_PUSHBUTTON, ID_PREVIEW);
        A.status = mk("STATIC", "", SS_LEFT, ID_STATUS);
        A.list = mk(WC_LISTVIEWA, "", LVS_REPORT | LVS_SHOWSELALWAYS | LVS_SINGLESEL | WS_BORDER, ID_LIST);
        ListView_SetExtendedListViewStyle(A.list, LVS_EX_FULLROWSELECT | LVS_EX_GRIDLINES | LVS_EX_DOUBLEBUFFER | LVS_EX_LABELTIP | LVS_EX_INFOTIP);
        const char *cols[] = {"Resolution", "Window", "Frame", "Coin orders"};
        int cw[] = {S(80), S(90), S(70), S(400)};
        for (int i = 0; i < 4; i++) {
            LVCOLUMNA c{}; c.mask = LVCF_TEXT | LVCF_WIDTH; c.pszText = (LPSTR)cols[i]; c.cx = cw[i];
            SendMessageA(A.list, LVM_INSERTCOLUMNA, i, (LPARAM)&c);
        }
        mk("BUTTON", "Copy route inputs", BS_PUSHBUTTON, ID_COPY);
        mk("BUTTON", "Export CSV...", BS_PUSHBUTTON, ID_CSV);
        A.info = mk("STATIC", "", SS_LEFT, ID_INFO);
        A.hover = mk("STATIC", LEGEND, SS_LEFT, ID_HOVER);
        A.view = CreateWindowExA(WS_EX_CLIENTEDGE, "WHGView", "", WS_CHILD | WS_VISIBLE | WS_TABSTOP, 0, 0, 10, 10, h, nullptr, GetModuleHandle(nullptr), nullptr);
        mk("BUTTON", "|<", BS_PUSHBUTTON, ID_FIRST); mk("BUTTON", "<", BS_PUSHBUTTON, ID_PREV);
        mk("BUTTON", "Play", BS_PUSHBUTTON, ID_PLAY);
        mk("BUTTON", ">", BS_PUSHBUTTON, ID_NEXT); mk("BUTTON", ">|", BS_PUSHBUTTON, ID_LAST);
        HWND sp = mk("COMBOBOX", "", CBS_DROPDOWNLIST, ID_SPEED);
        for (const char *s : {"0.25x", "0.5x", "1x (40 fps)", "4x"}) SendMessageA(sp, CB_ADDSTRING, 0, (LPARAM)s);
        SendMessageA(sp, CB_SETCURSEL, 2, 0);
        mk("BUTTON", "Fit", BS_AUTOCHECKBOX, ID_FIT); Button_SetCheck(item(ID_FIT), BST_CHECKED);
        mk("BUTTON", "Trail", BS_AUTOCHECKBOX, ID_TRAIL); Button_SetCheck(item(ID_TRAIL), BST_CHECKED);
        mk("BUTTON", "Probes", BS_AUTOCHECKBOX, ID_PROBES); Button_SetCheck(item(ID_PROBES), BST_CHECKED);
        A.slider = mk(TRACKBAR_CLASSA, "", TBS_HORZ | TBS_NOTICKS, ID_SLIDER);
        updateInfo();
        std::string def = exeDir() + "\\whg_data.dat";
        SetWindowTextA(item(ID_DATA), def.c_str());
        loadDataFile(def, true);
        applyGame();
        layout();
        return 0;
    }
    case WM_SIZE: layout(); return 0;
    // splitter between the left panel and the view: drag to give the results list more room
    case WM_SETCURSOR:
        if (LOWORD(l) == HTCLIENT) {
            POINT p; GetCursorPos(&p); ScreenToClient(h, &p);
            if (A.splitDrag || (p.x >= A.splitX0 - 2 && p.x <= A.splitX1 + 2)) { SetCursor(LoadCursor(nullptr, IDC_SIZEWE)); return TRUE; }
        }
        break;
    case WM_LBUTTONDOWN: {
        int x = GET_X_LPARAM(l);
        if (x >= A.splitX0 - 2 && x <= A.splitX1 + 2) { A.splitDrag = true; SetCapture(h); }
        return 0;
    }
    case WM_MOUSEMOVE:
        if (A.splitDrag) { A.leftW = std::max(1, GET_X_LPARAM(l) - S(8)); layout(); }
        return 0;
    case WM_LBUTTONUP:
        if (A.splitDrag) { A.splitDrag = false; ReleaseCapture(); }
        return 0;
    case WM_LBUTTONDBLCLK: {   // double-click the splitter: back to the automatic width
        int x = GET_X_LPARAM(l);
        if (x >= A.splitX0 - 2 && x <= A.splitX1 + 2) { A.leftW = 0; layout(); }
        return 0;
    }
    case WM_GETMINMAXINFO: { auto *mm = (MINMAXINFO *)l; mm->ptMinTrackSize = {S(900), S(560)}; return 0; }
    case WM_COMMAND: {
        int id = LOWORD(w), code = HIWORD(w);
        switch (id) {
        case ID_BROWSE: {
            char fn[MAX_PATH] = "";
            OPENFILENAMEA of{}; of.lStructSize = sizeof(of); of.hwndOwner = h; of.lpstrFilter = "whgbf data (*.dat)\0*.dat\0All files\0*.*\0";
            of.lpstrFile = fn; of.nMaxFile = MAX_PATH; of.Flags = OFN_FILEMUSTEXIST;
            if (GetOpenFileNameA(&of)) { SetWindowTextA(item(ID_DATA), fn); loadDataFile(fn, false); }
            return 0;
        }
        case ID_DATA:
            if (code == EN_KILLFOCUS) { std::string p = getText(item(ID_DATA)); if (p != A.dataPath) loadDataFile(p, false); }
            return 0;
        case ID_GAME:
            if (code == CBN_SELCHANGE) {
                int gs = (int)SendMessageA(item(ID_GAME), CB_GETCURSEL, 0, 0), g = gs == 0 ? 1 : (gs == 3 ? 3 : 2);
                if (A.running > 0) { SendMessageA(item(ID_GAME), CB_SETCURSEL, gameSel(), 0); return 0; }
                std::string p = exeDir() + (gs == 3 ? "\\whg3_data.dat" : gs == 2 ? "\\whg21_data.dat" : gs == 1 ? "\\whg2_data.dat" : "\\whg_data.dat");
                SetWindowTextA(item(ID_DATA), p.c_str());
                if (loadDataFile(p, false)) {
                    SetWindowTextA(item(ID_RES), g == 3 ? "900x600" : g == 2 ? "700x500 500h 501hd 1000w" : "484hd 444h 402h 700x498");
                    SendMessageA(item(ID_LEVEL), CB_SETCURSEL, 0, 0);
                    std::lock_guard<std::mutex> lk(A.mx); A.rows.clear(); listRebuild();
                } else SendMessageA(item(ID_GAME), CB_SETCURSEL, gameSel(), 0);
                InvalidateRect(A.view, nullptr, FALSE);
            }
            return 0;
        case ID_RUN: startRun(); return 0;
        case ID_STOP: A.cancel = true; setStatus("Stopping..."); return 0;
        case ID_PREVIEW: {
            if (!A.data) { MessageBoxA(h, "Load a data file first.", "whgbf", MB_ICONWARNING); return 0; }
            try {
                std::istringstream ss(getText(item(ID_RES))); std::string tok; ss >> tok;
                auto v = parseRes(tok.empty() ? "550x400" : tok);
                A.viewBackwards = SendMessageA(item(ID_MODE), CB_GETCURSEL, 0, 0) == 1;
                if (A.game == 2) openView2(curLevel(), v.at(0), nullptr, -1);
                else openView(curLevel(), v.at(0), nullptr, -1);
            } catch (std::exception &e) { MessageBoxA(h, e.what(), "whgbf", MB_ICONWARNING); }
            return 0;
        }
        case ID_COPY: {
            int r = selectedRow();
            if (r < 0 || A.rows[r].state != 2 || rowBest(A.rows[r]) < 0) { MessageBoxA(h, "Select a finished result with a route.", "whgbf", MB_ICONINFORMATION); return 0; }
            const Row &R = A.rows[r];
            if (A.game == 2) {
                std::string s = std::string(gameSel() == 2 ? "WHG2.1 " : "WHG2 ") + levelTag(A.level) + " " + R.res.label + " (" + std::to_string(R.res.W) + "x" + std::to_string(R.res.H) +
                                ") frame " + std::to_string(R.r2.frame) + "\r\n" + R.r2.inputs + "\r\n\r\nTAS mod recording (paste into the box, press N):\r\n" + R.r2.csv + "\r\n";
                copyText(s); setStatus("Copied the inputs and the TAS mod recording for " + R.res.label + " to the clipboard.");
                return 0;
            }
            std::string s = "WHG L" + std::to_string(A.level) + " " + R.res.label + " (" + std::to_string(R.res.W) + "x" + std::to_string(R.res.H) +
                            ") frame " + std::to_string(R.r.frame) + "\r\n" + R.r.inputs + "\r\n";
            copyText(s); setStatus("Copied " + std::to_string(R.r.moves.size()) + " inputs for " + R.res.label + " to the clipboard.");
            return 0;
        }
        case ID_CSV: exportCsv(); return 0;
        case ID_PLAY:
            if (!haveView()) return 0;
            A.playing = !A.playing;
            if (A.playing && A.frame >= A.frameMax) setFrame(0);
            SetWindowTextA(item(ID_PLAY), A.playing ? "Pause" : "Play");
            if (A.playing) {
                int sel = (int)SendMessageA(item(ID_SPEED), CB_GETCURSEL, 0, 0);
                int ms[] = {100, 50, 25, 25}; A.speed = sel == 3 ? 4 : 1;
                SetTimer(h, ID_TIMER, ms[std::max(0, std::min(3, sel))], nullptr);
            } else KillTimer(h, ID_TIMER);
            return 0;
        case ID_FIRST: setFrame(0); return 0;
        case ID_PREV: setFrame(A.frame - 1); return 0;
        case ID_NEXT: setFrame(A.frame + 1); return 0;
        case ID_LAST: setFrame(A.frameMax); return 0;
        case ID_FIT: A.fit = Button_GetCheck(item(ID_FIT)) == BST_CHECKED; if (A.fit && haveView()) { fitView(); InvalidateRect(A.view, nullptr, FALSE); } return 0;
        case ID_TRAIL: A.trail = Button_GetCheck(item(ID_TRAIL)) == BST_CHECKED; InvalidateRect(A.view, nullptr, FALSE); return 0;
        case ID_PROBES: A.probes = Button_GetCheck(item(ID_PROBES)) == BST_CHECKED; setFrame(A.frame); return 0;
        case ID_SPEED: if (code == CBN_SELCHANGE && A.playing) { SendMessageA(h, WM_COMMAND, ID_PLAY, 0); SendMessageA(h, WM_COMMAND, ID_PLAY, 0); } return 0;
        }
        break;
    }
    case WM_TIMER:
        if (w == ID_UITIMER) { flushList(); return 0; }
        if (w == ID_TIMER) {
            if (A.frame >= A.frameMax) { SendMessageA(h, WM_COMMAND, ID_PLAY, 0); return 0; }
            setFrame(A.frame + A.speed);
        }
        return 0;
    case WM_HSCROLL:
        if ((HWND)l == A.slider) setFrame((int)SendMessageA(A.slider, TBM_GETPOS, 0, 0));
        return 0;
    case WM_NOTIFY: {
        NMHDR *n = (NMHDR *)l;
        if (n->hwndFrom == A.list) {
            if (n->code == LVN_ITEMCHANGED) {
                NMLISTVIEW *nv = (NMLISTVIEW *)l;
                if ((nv->uNewState & LVIS_SELECTED) && !(nv->uOldState & LVIS_SELECTED)) {
                    int r = (int)nv->lParam;
                    Row copy;
                    { std::lock_guard<std::mutex> g(A.mx); copy = A.rows[r]; }
                    A.viewBackwards = A.backwards;
                    if (A.game == 2) openView2(A.level, copy.res, copy.state == 2 ? &copy.r2 : nullptr, r);
                    else openView(A.level, copy.res, copy.state == 2 ? &copy.r : nullptr, r);
                }
            } else if (n->code == LVN_COLUMNCLICK) {
                int c = ((NMLISTVIEW *)l)->iSubItem;
                A.sortAsc = (A.sortCol == c) ? !A.sortAsc : true; A.sortCol = c;
                std::lock_guard<std::mutex> g(A.mx);
                listRebuild();
            }
        }
        return 0;
    }
    case WM_APP_DONE:
        for (auto &t : A.workers) if (t.joinable()) t.join();
        A.workers.clear();
        KillTimer(h, ID_UITIMER); flushList();
        EnableWindow(item(ID_RUN), TRUE); EnableWindow(item(ID_STOP), FALSE);
        { std::lock_guard<std::mutex> g(A.mx); updateRunStatus(); if (A.sortCol >= 0) listRebuild(); }
        return 0;
    case WM_DESTROY:
        stopWorkers();
        PostQuitMessage(0);
        return 0;
    }
    return DefWindowProcA(h, m, w, l);
}

int WINAPI WinMain(HINSTANCE hi, HINSTANCE, LPSTR, int show) {
    SetProcessDPIAware();
    INITCOMMONCONTROLSEX ic{sizeof(ic), ICC_LISTVIEW_CLASSES | ICC_BAR_CLASSES | ICC_STANDARD_CLASSES};
    InitCommonControlsEx(&ic);
    WNDCLASSA vc{}; vc.lpfnWndProc = ViewProc; vc.hInstance = hi; vc.hCursor = LoadCursor(nullptr, IDC_CROSS);
    vc.lpszClassName = "WHGView"; vc.style = CS_DBLCLKS;
    RegisterClassA(&vc);
    WNDCLASSA wc{}; wc.lpfnWndProc = WndProc; wc.hInstance = hi; wc.hCursor = LoadCursor(nullptr, IDC_ARROW);
    wc.hbrBackground = (HBRUSH)(COLOR_BTNFACE + 1); wc.lpszClassName = "WHGBF"; wc.style = CS_DBLCLKS;
    wc.hIcon = LoadIcon(hi, MAKEINTRESOURCE(1));
    RegisterClassA(&wc);
    HWND h = CreateWindowExA(0, "WHGBF", "WHG Bruteforcer - Flash 11.4 resolution-exact", WS_OVERLAPPEDWINDOW | WS_CLIPCHILDREN,
                             CW_USEDEFAULT, CW_USEDEFAULT, S(1400), S(860), nullptr, nullptr, hi, nullptr);
    ShowWindow(h, show); UpdateWindow(h);
    MSG msg;
    while (GetMessageA(&msg, nullptr, 0, 0)) {
        if (msg.message == WM_KEYDOWN && msg.hwnd != A.view && GetFocus() != item(ID_RES) && GetFocus() != item(ID_DATA) &&
            GetFocus() != item(ID_TARGET) && GetFocus() != item(ID_THREADS) && GetFocus() != A.list &&
            (msg.wParam == VK_SPACE || msg.wParam == VK_LEFT || msg.wParam == VK_RIGHT)) {
            SendMessageA(A.view, WM_KEYDOWN, msg.wParam, msg.lParam); continue;
        }
        TranslateMessage(&msg); DispatchMessageA(&msg);
    }
    return 0;
}

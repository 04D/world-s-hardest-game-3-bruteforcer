// bf3.hpp — Two-stage World's Hardest Game 3 planner and frame-exact bruteforcer
#pragma once
#include "whg3.hpp"
#include <atomic>
#include <string>
#include <vector>

namespace whg {

struct MacroPlan3 {
    int lbFrames = 0;                 // wall-only lower-bound frames (including 70f remote cuts)
    int branchCount = 0;              // number of room-to-room transitions
    int revisitCount = 0;             // repeated-room transitions (backtracking)
    double score = 0.0;               // candidate ranking: lb + transition/revisit penalties
    std::vector<int> keyOrder;        // global key indices in visit order
    std::vector<int> roomTrace;       // sequence of room indices
    std::vector<uint8_t> collectCoins;// aligned with roomTrace: collect this room's coins on this visit
    std::vector<std::string> jobs;    // explicit room-to-room bruteforce jobs
    std::string summary;              // human-readable plan description
};

struct Opts3 {
    int maxT = 10000;
    int planIdx = -1;                 // -1 = auto, >=0 = restrict to a specific Stage-1 plan
    int maxCandidatePlans = 3;        // auto mode: try the best-ranked macro candidates
    int beamWidth = 4096;             // max states per frame in Stage 2 (0 = unlimited exact BFS/A*)
    bool allowDeaths = true;
    bool nocoins = false;
    bool quiet = false;
    bool exhaustive = false;          // try every Stage-1 plan instead of only the top candidates
    bool customRoute = false;         // use the hardcoded A2->B2->C2->B2->B3->B2->B1->B2->C2 route
    bool animKeys = false;            // collect every room key, even if no door needs it (cutscene clips)
    int swapA = -1, swapB = -1;       // experiment: swap two room visits in each Stage-1 plan
    int animRoom = -1;                // collect this room's optional keys (cutscene clips)
    std::vector<int> coinOrder;       // optional forced global coin order (serpentine tests)
    int enemyFrameOverride = -1;      // test a different enemy phase at a saved state
    // Debug/resume support: start Stage 2 from a saved exact state and/or stop early.
    bool hasStartState = false;
    State3 startState{};
    int startJob = 0;
    int maxJobs = 0;                  // 0 = all jobs
    std::string stateOut;             // save the exact state after each solved job
};

struct Bf3Result {
    int frame = -1;
    long states = 0;
    int lb0 = 0;
    int deaths = 0;
    std::vector<int> moves;           // 0..8 per frame
    std::string inputs;               // "U UR - ..."
    std::string roomPath;             // "A2 -> B2 -> C2 ..."
    std::vector<std::string> jobs;    // room-to-room jobs actually solved
    bool verified = false;            // replaying the inputs from the start wins
    int replayDeaths = 0;             // deaths observed during that replay
};

// Stage 1: Analyze room/key/door/coin/finish dependency graph and enumerate top macro-plans
std::vector<MacroPlan3> planLevel3(const Level3 &L, int maxPlans = 16, bool nocoins = false,
                                   int maxExpansions = 0);

// Stage 2: Frame-exact bruteforce using Stage 1's wall-distance heuristic and Flash 11.4 enemy hit tests
Bf3Result runBf3(const Level3 &L, const Opts3 &o, int q = 1, const std::atomic<bool> *cancel = nullptr);

} // namespace whg

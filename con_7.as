package TWHG3_AG_fla
{
   import flash.display.MovieClip;
   import flash.display.StageQuality;
   import flash.display.StageScaleMode;
   import flash.events.ContextMenuEvent;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.media.SoundChannel;
   import flash.net.SharedObject;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLVariables;
   import flash.net.navigateToURL;
   import flash.text.*;
   import flash.text.engine.*;
   import flash.text.ime.*;
   import flash.ui.ContextMenu;
   import flash.ui.ContextMenuItem;
   import flash.ui.Keyboard;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1069")]
   public dynamic class con_7 extends MovieClip
   {
      
      public var g:MovieClip;
      
      public var player:MovieClip;
      
      public var player2:MovieClip;
      
      public var player3:MovieClip;
      
      public var player4:MovieClip;
      
      public var enemies:MovieClip;
      
      public var enemies2:MovieClip;
      
      public var enemies3:MovieClip;
      
      public var enemies4:MovieClip;
      
      public var walls:MovieClip;
      
      public var bars:MovieClip;
      
      public var credits:MovieClip;
      
      public var speechMc:MovieClip;
      
      public var coinsMc:MovieClip;
      
      public var keysMc:MovieClip;
      
      public var keyboard:Array;
      
      public var moveReady:Boolean;
      
      public var gamePaused:Boolean;
      
      public var speed:Number;
      
      public var playerSizeWalls:Number;
      
      public var curCheck:MovieClip;
      
      public var curCheck_num:Number;
      
      public var curCheck_mapRow:Number;
      
      public var curCheck_mapCol:String;
      
      public var curSpeech:Number;
      
      public var enemyTolerance:Number;
      
      public var dieFadeSpeed:Number;
      
      public var mute_sfx:Boolean;
      
      public var mute_music:Boolean;
      
      public var curQuality:String;
      
      public var curTip:String;
      
      public var autoSavingOn:Boolean;
      
      public var speechBubblesOn:Boolean;
      
      public var motionTrailsOn:Boolean;
      
      public var enemiesStop:Array;
      
      public var enemies2Stop:Array;
      
      public var enemies3Stop:Array;
      
      public var enemies4Stop:Array;
      
      public var enemiesFrames:Array;
      
      public var enemies2Frames:Array;
      
      public var enemies3Frames:Array;
      
      public var enemies4Frames:Array;
      
      public var invincible:Boolean;
      
      public var itemFade:Number;
      
      public var playerResetFade1:Number;
      
      public var playerResetFade2:Number;
      
      public var justFinishedGoldCut:Boolean;
      
      public var dontShowGoldCutAgain:Boolean;
      
      public var speech:Number;
      
      public var speechShadow:Number;
      
      public var isMapSpeech:Boolean;
      
      public var mapSpeechElement:Number;
      
      public var deaths:Number;
      
      public var level:Number;
      
      public var mapRow:Number;
      
      public var mapCol:String;
      
      public var mapCol_num:Number;
      
      public var coins:Number;
      
      public var wonLevel:Boolean;
      
      public var wonLevelTimer_total:Number;
      
      public var wonLevelTimer:Number;
      
      public var speechOn:Boolean;
      
      public var speechTimer_total:Number;
      
      public var speechTimer_min:Number;
      
      public var speechTimer:Number;
      
      public var speechTimer_showAfterDie:Number;
      
      public var speechAlpha:Number;
      
      public var delayedSpeechOn:Boolean;
      
      public var delayedSpeechTimer_total:Number;
      
      public var delayedSpeechTimer:Number;
      
      public var shadow1:Number;
      
      public var shadow2:Number;
      
      public var shadow3:Number;
      
      public var maxChecks:Number;
      
      public var maxDoors:Number;
      
      public var mapLeft:Number;
      
      public var mapRight:Number;
      
      public var mapTop:Number;
      
      public var mapBottom:Number;
      
      public var justDied:Boolean;
      
      public var justSwitchedMapWithCheck:Boolean;
      
      public var inMainGame:Boolean;
      
      public var doorOpenCutOn:Boolean;
      
      public var doorOpenCutOn_gold:Boolean;
      
      public var doorOpenCutKey:Number;
      
      public var doorOpenCutTimer:Number;
      
      public var doorOpenCutTimer_total:Number;
      
      public var playerColor:Number;
      
      public var justGotItem:Boolean;
      
      public var mapsDiscovered:Array;
      
      public var wallTiles:Array;
      
      public var tileSize:Number;
      
      public var halfTile:Number;
      
      public var tilesHor:Number;
      
      public var tilesVer:Number;
      
      public var menuHotkeyDelay:Number;
      
      public var menuHotkeyDelay_total:Number;
      
      public var skipTipDelay:Number;
      
      public var skipTipDelay_total:Number;
      
      public var skipFirstMove:Boolean;
      
      public var pL:Number;
      
      public var pR:Number;
      
      public var pT:Number;
      
      public var pB:Number;
      
      public var pLps:Number;
      
      public var pRps:Number;
      
      public var pTps:Number;
      
      public var pBps:Number;
      
      public var pLms:Number;
      
      public var pRms:Number;
      
      public var pTms:Number;
      
      public var pBms:Number;
      
      public var pLms2:Number;
      
      public var pRms2:Number;
      
      public var pTms2:Number;
      
      public var pBms2:Number;
      
      public var aL:Boolean;
      
      public var aR:Boolean;
      
      public var aT:Boolean;
      
      public var aB:Boolean;
      
      public var aTR:Boolean;
      
      public var aTL:Boolean;
      
      public var aBR:Boolean;
      
      public var aBL:Boolean;
      
      public var jTR:Boolean;
      
      public var jTL:Boolean;
      
      public var jBR:Boolean;
      
      public var jBL:Boolean;
      
      public var saveDataObject:SharedObject;
      
      public var justLoaded:Boolean;
      
      public var gotSaveData:Boolean;
      
      public var doorOpenFrame:Number;
      
      public var justPlayedSfx:Boolean;
      
      public var playerFadingIn:Boolean;
      
      public var finalCutsceneOn:Boolean;
      
      public var finalCutscene_timer:Number;
      
      public var finalCutscene_paused:Boolean;
      
      public var wonGame:Boolean;
      
      public var wonGameFadeSpeed:Number;
      
      public var soundThatWasJustPlayed:Object;
      
      public var scriptRequest:URLRequest;
      
      public var scriptLoader:URLLoader;
      
      public var scriptVars:URLVariables;
      
      public var nameToSend:String;
      
      public var scoreToSend:Number;
      
      public var scoreSent:Boolean;
      
      public var mapCoins:Array;
      
      public var mapCoins_temp:Array;
      
      public var mapCoins_reset:Array;
      
      public var levelCoins:Array;
      
      public var mapKeys:Array;
      
      public var mapKeys_temp:Array;
      
      public var mapKeys_reset:Array;
      
      public var levelFinishes:Array;
      
      public var levelStarts:Array;
      
      public var mapPaint:Array;
      
      public var mapSpeeches:Array;
      
      public var mapSpeeches_reset:*;
      
      public var deathSpeeches:Array;
      
      public var randomDeathsSpeechInterval:Number;
      
      public var randomDeathSpeeches:Array;
      
      public var mapEntrances:Array;
      
      public var sfxChannel:SoundChannel;
      
      public var musicChannel:SoundChannel;
      
      public var music:musicSound;
      
      public var sfx_blank:blankSound;
      
      public var sfx_coin:coinSound;
      
      public var sfx_die:dieSound;
      
      public var sfx_win:winSound;
      
      public var sfx_speech:speechSound;
      
      public var sfx_tip:tipSound;
      
      public var sfx_select:selectSound;
      
      public var sfx_check:checkSound;
      
      public var sfx_key:keySound;
      
      public var sfx_door:doorSound;
      
      public var sfx_paint:paintSound;
      
      public var contextMenuItem1:ContextMenuItem;
      
      public var contextMenuItem2:ContextMenuItem;
      
      public var contextMenuItem3:ContextMenuItem;
      
      public var myContextMenu:ContextMenu;
      
      public var creditsTimer_total:Number;
      
      public var creditsTimer:Number;
      
      public var creditsFade:Number;
      
      public var creditsFadeIn:Boolean;
      
      public var creditsFadeOut:Boolean;
      
      public var creditsAlpha:Number;
      
      public var url_snubbyLand:URLRequest;
      
      public var url_music:URLRequest;
      
      public var url_sponsor:URLRequest;
      
      public var url_highscores:URLRequest;
      
      public function con_7()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      public function main(param1:Event) : void
      {
         this.updateDebug();
         if(this.keyboardNow[Keyboard.SPACE])
         {
            this.speed = 1;
         }
         else
         {
            this.speed = 4;
         }
         if(this.progressForwards)
         {
            this.mainForwards();
         }
         else if(this.progressBackwards)
         {
            if(this.keyboardNow[Keyboard.SHIFT])
            {
               this.mainBackwards(3);
            }
            else
            {
               this.mainBackwards();
            }
         }
         this.updateBars();
         this.updateKeyboards();
         this.menuHotkeys();
         this.checkHotkeys();
         this.updateGameState();
      }
      
      public function mainForwards() : void
      {
         var _loc1_:con_7 = this;
         var _loc2_:Number = Number(_loc1_.framesSinceHitEnemies) + 1;
         _loc1_.framesSinceHitEnemies = _loc2_;
         _loc1_ = this;
         _loc2_ = Number(_loc1_.framesSinceSafe) + 1;
         _loc1_.framesSinceSafe = _loc2_;
         this.updateBars();
         this.calculateMovement();
         this.justProgressedScene = false;
         if(!this.inMainGame)
         {
            this.advanceTips();
         }
         this.playerFadeOut();
         this.respawnPlayer();
         if(this.level > 0 && this.level < 6)
         {
            this.checkForMapSwitch();
         }
         this.checkLevelComplete();
         if(this.tasMode != "cutscene" && !this.justProgressedScene)
         {
            _loc1_ = this;
            _loc2_ = Number(_loc1_.currentSceneFrame) + 1;
            _loc1_.currentSceneFrame = _loc2_;
            this.createFrame();
         }
         this.hitEnemies();
         this.doorOpenCut();
         this.getCoins();
         this.playerFadeIn();
         this.finalCutscene();
         this.wonGameFadeOut();
         if(!this.doorOpenCutOn && !this.doorOpenCutOn_gold)
         {
            this.getKeys();
            this.getPaint();
         }
         this.progressPlayerTrails();
         this.fadeItems();
         this.hitCheckpointButtons();
         this.updateSpeeches();
         if(this.level > 0 && this.level < 6)
         {
            this.hitChecks();
         }
         this.justPlayedSfx = false;
         this.writeFrameData();
      }
      
      public function mainBackwards(f:Number = 1) : void
      {
         this.currentSceneFrame -= f;
         while(this.currentSceneFrame < 0)
         {
            if(this.scene == 0)
            {
               this.currentSceneFrame = 0;
               break;
            }
            var _loc2_:con_7 = this;
            var _loc3_:Number = Number(_loc2_.scene) - 1;
            _loc2_.scene = _loc3_;
            this.currentSceneFrame += this.tasDataObject.data.scenes[this.scene].frames.length;
         }
         this.loadScene(this.scene,this.currentSceneFrame);
      }
      
      public function checkHotkeys() : void
      {
         var i:Number = 0;
         this.progressForwardsPrevious = this.progressForwards;
         this.progressForwards = false;
         this.progressBackwards = false;
         if(!this.gamePaused)
         {
            if(this.keyRisingEdge(Keyboard.COMMA))
            {
               if(this.currentSceneFrame == 0)
               {
                  if(this.tasDataObject.data.scenes[this.scene - 1])
                  {
                     this.loadScene(this.scene - 1);
                  }
               }
               else
               {
                  this.loadScene(this.scene);
               }
            }
            else if(this.keyRisingEdge(Keyboard.PERIOD))
            {
               if(this.keyboardNow[Keyboard.SHIFT])
               {
                  i = this.scene + 1;
                  while(i < this.tasDataObject.data.scenes.length)
                  {
                     if(this.scenesMatch(this,this.tasDataObject.data.scenes[i]))
                     {
                        this.tasDataObject.data.scenes.splice(this.scene,i - this.scene);
                        this.loadScene(this.scene);
                        break;
                     }
                     i++;
                  }
               }
               else if(this.tasDataObject.data.scenes[this.scene + 1])
               {
                  this.loadScene(this.scene + 1);
               }
               else
               {
                  this.loadScene(this.scene,this.tasDataObject.data.scenes[this.scene].frames.length - 1);
               }
            }
            else if(this.keyboardNow[Keyboard.Q] || this.keyRisingEdge(Keyboard.W))
            {
               if(!this.tasDataObject.data.scenes[this.scene].locked)
               {
                  this.progressForwards = true;
                  this.tasMode = "write";
               }
            }
            else if(this.keyboardNow[Keyboard.A] || this.keyRisingEdge(Keyboard.S))
            {
               if(this.keyboardNow[Keyboard.CONTROL] && this.keyRisingEdge(Keyboard.S))
               {
                  this.saveTasData();
               }
               else if(this.tasDataObject.data.scenes[this.scene].frames[this.currentSceneFrame].inputTexts)
               {
                  this.progressForwards = true;
                  this.tasMode = "read";
               }
            }
            else if(this.keyboardNow[Keyboard.Z] || this.keyRisingEdge(Keyboard.X))
            {
               this.progressBackwards = true;
               this.tasMode = "read";
            }
         }
         if(this.keyRisingEdge(Keyboard.L))
         {
            if(this.keyboardNow[Keyboard.CONTROL])
            {
               this.loadTasData();
            }
            else
            {
               this.tasDataObject.data.scenes[this.scene].locked = false;
            }
         }
         if(this.keyboardNow[Keyboard.R])
         {
            this.resolution = this.getResolution();
         }
         if(this.keyRisingEdge(Keyboard.B))
         {
            this.safeMode = !this.safeMode;
         }
         if((this.doorOpenCutOn || this.doorOpenCutOn_gold) && this.doorOpenCutTimer < 60 && this.doorOpenCutTimer >= 0 && !this.gamePaused)
         {
            this.progressForwards = true;
            this.tasMode = "cutscene";
         }
         if(this.keyRisingEdge(Keyboard.EQUAL))
         {
            if(this.barDisplay >= 9)
            {
               this.barDisplay = 0;
            }
            else
            {
               var _loc2_:con_7 = this;
               var _loc3_:Number = Number(_loc2_.barDisplay) + 1;
               _loc2_.barDisplay = _loc3_;
            }
         }
         else if(this.keyRisingEdge(Keyboard.MINUS))
         {
            if(this.barDisplay <= 0)
            {
               this.barDisplay = 9;
            }
            else
            {
               _loc2_ = this;
               _loc3_ = Number(_loc2_.barDisplay) - 1;
               _loc2_.barDisplay = _loc3_;
            }
         }
         i = 0;
         while(i < 10)
         {
            if(this.keyRisingEdge(i + 48))
            {
               this.barDisplay = i;
            }
            i++;
         }
      }
      
      public function goToNextScene(transition:String = "none") : void
      {
         this.sceneTransition = transition;
         this.justProgressedScene = true;
         if(this.scene >= 0)
         {
            this.tasDataObject.data.scenes[this.scene].locked = true;
         }
         var _loc2_:con_7 = this;
         var _loc3_:Number = Number(_loc2_.scene) + 1;
         _loc2_.scene = _loc3_;
         this.currentSceneFrame = 0;
         if(!this.tasDataObject.data.scenes[this.scene])
         {
            this.tasDataObject.data.scenes.push({});
            this.tasDataObject.data.scenes[this.scene].frames = new Array();
            this.tasDataObject.data.scenes[this.scene].locked = !this.inMainGame;
            this.createFrame();
            this.saveScene();
         }
         else if(!this.scenesMatch(this,this.tasDataObject.data.scenes[this.scene]))
         {
            this.tasDataObject.data.scenes.splice(this.scene,0,{});
            this.tasDataObject.data.scenes[this.scene].frames = new Array();
            this.tasDataObject.data.scenes[this.scene].locked = !this.inMainGame;
            this.createFrame();
            this.saveScene();
         }
      }
      
      public function scenesMatch(scene1:Object, scene2:Object) : Boolean
      {
         if(scene1.sceneTransition == scene2.sceneTransition)
         {
            if(scene1.inMainGame == true && scene2.inMainGame == true)
            {
               if(scene1.level == 0 && scene2.level == 0)
               {
                  return true;
               }
               if(scene1.level == scene2.level && scene1.mapRow == scene2.mapRow && scene1.mapCol == scene2.mapCol)
               {
                  return true;
               }
            }
            else if(scene1.inMainGame == false && scene2.inMainGame == false)
            {
               if(scene1.level == scene2.level)
               {
                  if(scene1.level != 1)
                  {
                     return true;
                  }
                  if(scene1.curTip == scene2.curTip)
                  {
                     return true;
                  }
               }
            }
         }
         this.updateBars();
         return false;
      }
      
      public function saveScene() : void
      {
         this.tasDataObject.data.scenes[this.scene].level = this.level;
         this.tasDataObject.data.scenes[this.scene].inMainGame = this.inMainGame;
         this.tasDataObject.data.scenes[this.scene].sceneTransition = this.sceneTransition;
         if(this.inMainGame)
         {
            if(this.level != 0)
            {
               this.tasDataObject.data.scenes[this.scene].mapRow = this.mapRow;
               this.tasDataObject.data.scenes[this.scene].mapCol = this.mapCol;
            }
         }
         if(!this.inMainGame && this.level == 1)
         {
            this.comment = "write current tip here";
            this.tasDataObject.data.scenes[this.scene].curTip = this.curTip;
         }
         this.tasDataObject.flush();
      }
      
      public function resetCoinAlphas() : void
      {
         var i:Number = 0;
         if(!this.coinsMc)
         {
            return;
         }
         while(true)
         {
            if(!this.coinsMc["c" + i])
            {
               break;
            }
            this.coinsMc["c" + i].alpha = 1;
            i++;
         }
      }
      
      public function resetKeyAlphas() : void
      {
         var i:Number = 0;
         if(!this.keysMc)
         {
            return;
         }
         while(i < this.mapKeys[this.level].length)
         {
            if(this.keysMc["k" + i])
            {
               this.keysMc["k" + i].alpha = 1;
            }
            i++;
         }
      }
      
      public function resetDoorStates() : void
      {
         var i:Number = 0;
         while(i < this.mapKeys[this.level].length)
         {
            if(this.walls["d" + i])
            {
               this.walls["d" + i].gotoAndStop(1);
            }
            i++;
         }
      }
      
      public function resetPaintAlpha() : void
      {
         if(this.g.paint)
         {
            this.g.paint.alpha = 1;
         }
      }
      
      public function resetCredits() : void
      {
         this.creditsTimer_total = 30 * 3.5;
         this.creditsTimer = this.creditsTimer_total;
         this.creditsFade = 0.1;
         this.creditsFadeIn = false;
         this.creditsFadeOut = false;
         this.creditsAlpha = 0.7;
         if(this.credits)
         {
            this.credits.alpha = 1;
            this.credits.gotoAndStop(1);
         }
      }
      
      public function resetWonLevelData() : void
      {
         this.wonLevel = false;
         this.wonLevelTimer = 0;
      }
      
      public function loadScene(scene:Number, frame:Number = 0) : void
      {
         this.comment = "RESETS";
         this.resetArrays();
         this.resetPaint();
         this.resetWonLevelData();
         this.deaths = 0;
         this.coins = 0;
         this.playerColor = 1;
         this.speechOn = false;
         this.delayedSpeechOn = false;
         this.dontShowGoldCutAgain = false;
         this.moveReady = true;
         this.playerFadingIn = false;
         this.comment = "REMOVES";
         this.hideSpeech();
         if(!this.inMainGame)
         {
            this.comment = "remove tip listeners";
            this.g.tip.playGameButton.removeEventListener(MouseEvent.CLICK,this.buttonClick);
            this.g.tip.playGameButton.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover);
            this.g.tip.playGameButton.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave);
         }
         this.comment = "GO TO";
         this.scene = scene;
         this.currentSceneFrame = frame;
         this.level = this.tasDataObject.data.scenes[this.scene].level;
         this.inMainGame = this.tasDataObject.data.scenes[this.scene].inMainGame;
         this.curTip = null;
         this.skipTipDelay = 0;
         if(this.inMainGame)
         {
            if(this.level == 0)
            {
               this.g.gotoAndStop("l0");
            }
            else if(this.level == 6)
            {
               this.g.gotoAndStop("submit1");
            }
            else
            {
               this.mapRow = this.tasDataObject.data.scenes[this.scene].mapRow;
               this.mapCol = this.tasDataObject.data.scenes[this.scene].mapCol;
               this.enumerateMapCol();
               this.g.gotoAndStop("l" + this.level + "_" + this.mapCol + this.mapRow);
            }
            this.getGameElements();
         }
         else
         {
            this.g.gotoAndStop("tip");
            if(this.level == 1)
            {
               this.curTip = this.tasDataObject.data.scenes[this.scene].curTip;
               if(this.curTip == "1a")
               {
                  this.g.tip.gotoAndStop(1);
               }
               else if(this.curTip == "1b")
               {
                  this.g.tip.gotoAndStop(2);
               }
            }
            else
            {
               this.g.tip.gotoAndStop(this.level + 1);
            }
         }
         this.comment = "SETS";
         this.resetCredits();
         this.initEnemiesStop();
         this.gameStop();
         this.setEnemiesAtFrame(this.currentSceneFrame);
         this.setPlayerAtFrame(this.currentSceneFrame);
         this.initCoins();
         this.initKeys();
         this.initPaint();
         this.resetCoinAlphas();
         this.resetKeyAlphas();
         this.resetDoorStates();
         this.resetPaintAlpha();
         this.comment = "SIMULATES";
         this.simulateGame(this.tasDataObject.data,scene,frame);
         if(!this.inMainGame)
         {
            this.comment = "go to cube, go to button and add listener";
            this.g.tip.square.gotoAndStop(this.playerColor);
            this.g.tip.playGameButton.buttonMode = true;
            this.g.tip.playGameButton.gotoAndStop(1);
            this.g.tip.playGameButton.addEventListener(MouseEvent.CLICK,this.buttonClick);
            this.g.tip.playGameButton.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover);
            this.g.tip.playGameButton.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave);
            if(this.level == 4)
            {
               this.g.bg.gotoAndStop(2);
            }
            else if(this.level == 5)
            {
               this.g.bg.gotoAndStop(3);
            }
            else
            {
               this.g.bg.gotoAndStop(1);
            }
         }
      }
      
      public function simulateGame(G:Object, endScene:Number, endFrame:Number) : void
      {
         this.scene = 0;
         while(this.scene < endScene)
         {
            if(G.scenes[endScene].level == G.scenes[this.scene].level && G.scenes[this.scene].inMainGame)
            {
               if(G.scenes[this.scene].level == 0)
               {
                  this.simulateScene(G.scenes[this.scene],"room");
               }
               else if(G.scenes[endScene].mapRow == G.scenes[this.scene].mapRow && G.scenes[endScene].mapCol == G.scenes[this.scene].mapCol)
               {
                  this.simulateScene(G.scenes[this.scene],"room");
               }
               else
               {
                  this.simulateScene(G.scenes[this.scene],"level");
               }
            }
            else
            {
               this.simulateScene(G.scenes[this.scene],"game");
            }
            var _loc4_:con_7 = this;
            var _loc5_:Number = Number(_loc4_.scene) + 1;
            _loc4_.scene = _loc5_;
         }
         this.simulateScene(G.scenes[this.scene],"room",endFrame);
         this.updatePlayerColor();
         if(this.inMainGame)
         {
            if(this.walls.gd && this.coins == this.levelCoins[this.level])
            {
               this.walls.gd.gotoAndStop("open");
            }
            this.getWallTiles();
         }
      }
      
      public function simulateScene(S:Object, mode:String, end:Number = -1) : void
      {
         if(end == -1)
         {
            end = Number(S.frames.length);
         }
         this.level = S.level;
         this.inMainGame = S.inMainGame;
         if(this.level != 0 && this.inMainGame)
         {
            this.mapRow = S.mapRow;
            this.mapCol = S.mapCol;
            this.enumerateMapCol();
            if(mode == "level" || mode == "room")
            {
               this.addMapDiscovered(this.mapCol,this.mapRow);
            }
         }
         this.curTip = null;
         if(!this.inMainGame)
         {
            if(this.level == 1)
            {
               this.curTip = S.curTip;
            }
            this.skipTipDelay = this.skipTipDelay_total;
            if(this.level == 1 && this.curTip == "1b")
            {
               var _loc4_:con_7 = this;
               var _loc5_:Number = _loc4_.skipTipDelay - 1;
               _loc4_.skipTipDelay = _loc5_;
            }
         }
         this.currentSceneFrame = 0;
         while(this.currentSceneFrame < end)
         {
            this.simulateFrame(S.frames[this.currentSceneFrame],mode,false);
            _loc4_ = this;
            _loc5_ = Number(_loc4_.currentSceneFrame) + 1;
            _loc4_.currentSceneFrame = _loc5_;
         }
         if(this.currentSceneFrame != S.frames.length)
         {
            this.simulateFrame(S.frames[this.currentSceneFrame],mode,true);
         }
      }
      
      public function simulateFrame(F:Object, mode:String, eventsOnly:Boolean) : void
      {
         var k:Number = 0;
         if(mode == "room")
         {
            comment = "important for this to be done before events are simulated";
            this.simulateDoorAnimations();
         }
         while(k < F.events.length)
         {
            this.simulateEvent(F.events[k],mode);
            k++;
         }
         if(mode == "room")
         {
            this.fadeItems();
            this.playerFadeOut();
            this.playerFadeIn();
            this.progressWonLevelTimer();
            if(this.currentSceneFrame != 0 && this.level == 0)
            {
               this.progressCreditsAnimation();
            }
         }
         if(!eventsOnly)
         {
            this.simulateSkipTipDelay();
         }
      }
      
      public function simulateEvent(E:Object, mode:String) : void
      {
         if(E.type == "coin")
         {
            if(mode == "room" || mode == "level")
            {
               this.mapCoins[this.level][this.mapCol_num][this.mapRow][E.id] = true;
               this.mapCoins_temp[this.level][this.mapCol_num][this.mapRow][E.id] = true;
               var _loc3_:con_7 = this;
               var _loc4_:Number = _loc3_.coins + 1;
               _loc3_.coins = _loc4_;
               if(mode == "room")
               {
                  this.coinsMc["c" + E.id].alpha -= this.itemFade;
               }
               if(this.coins == this.levelCoins[this.level])
               {
                  if(mode == "room" && this.walls.gd)
                  {
                     this.walls.gd.gotoAndStop(2);
                     this.getWallTiles();
                  }
               }
            }
         }
         else if(E.type == "key")
         {
            if(mode == "room" || mode == "level")
            {
               this.mapKeys[this.level][E.id][4] = true;
               this.mapKeys_temp[this.level][E.id][4] = true;
               if(mode == "room")
               {
                  this.keysMc["k" + E.id].alpha -= this.itemFade;
               }
               if(this.walls["d" + E.id])
               {
                  if(mode == "room")
                  {
                     this.walls["d" + E.id].gotoAndStop(2);
                  }
                  else if(mode == "level")
                  {
                     debugLog("door exists in level mode");
                     this.walls["d" + E.id].gotoAndStop(40);
                  }
               }
            }
         }
         else if(E.type == "paint")
         {
            if(mode == "room" || mode == "level" || mode == "game")
            {
               this.mapPaint[this.level][2] = true;
               if(mode == "room")
               {
                  this.g.paint.alpha -= this.itemFade;
               }
               this.playerColor = this.level + 1;
            }
         }
         else if(E.type == "death")
         {
            if(this.finalCutsceneOn)
            {
               this.finalCutsceneOn = false;
               this.finalCutscene_timer = 0;
            }
            if(mode == "room")
            {
               this.moveReady = false;
               this.player.alpha = 1 - this.dieFadeSpeed;
               this.player2.alpha = 0;
               this.player3.alpha = 0;
               this.player4.alpha = 0;
            }
         }
         else if(E.type == "respawn")
         {
            if(mode == "room")
            {
               this.simulateRespawn();
            }
         }
         else if(E.type == "checkpoint")
         {
            if(this.level != 0 && this.level != 6)
            {
               this.curCheck_mapCol = this.mapCol;
               this.curCheck_mapRow = this.mapRow;
            }
            this.curCheck_num = E.id;
            this.simulateCheckpoint();
            this.curCheck = this.g["c" + this.curCheck_num];
         }
         else if(E.type == "wonLevel")
         {
            if(mode == "room")
            {
               this.simulateWinLevel();
            }
         }
      }
      
      public function simulateDoor(name:*) : void
      {
         if(this.walls[name])
         {
            if(this.walls[name].currentFrame == 77)
            {
               this.walls[name].gotoAndStop(1);
            }
            else if(this.walls[name].currentFrame != 1 && this.walls[name].currentFrame != 40)
            {
               this.walls[name].gotoAndStop(this.walls[name].currentFrame + 1);
            }
         }
      }
      
      public function simulateDoorAnimations() : void
      {
         var i:Number = 0;
         if(this.walls)
         {
            while(i < this.mapKeys[this.level].length)
            {
               this.simulateDoor("d" + i);
               i++;
            }
            this.simulateDoor("gd");
         }
      }
      
      public function keyDownFunc(param1:KeyboardEvent) : void
      {
         this.keyboard[param1.keyCode] = true;
         if(param1.keyCode == Keyboard.N)
         {
            debugLog("N start");
            this.bars.menuButton.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
            this.bars.toggleGraphicsQualityButton.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
            this.bars.menuButton.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
            debugLog("N end");
         }
      }
      
      public function keyUpFunc(param1:KeyboardEvent) : void
      {
         this.keyboard[param1.keyCode] = false;
      }
      
      public function noKeysDown() : void
      {
         var _loc1_:Number = 0;
         while(_loc1_ < this.keyboard.length)
         {
            this.keyboard[_loc1_] = false;
            _loc1_++;
         }
      }
      
      public function initKeyboards() : void
      {
         this.keyboard = new Array();
         var i:* = 0;
         while(i < 256)
         {
            this.keyboard[i] = false;
            i++;
         }
         this.keyboardNow = new Array();
         this.keyboardPrevious = new Array();
      }
      
      public function updateKeyboards() : void
      {
         this.keyboardPrevious = this.keyboardNow.concat();
         this.keyboardNow = this.keyboard.concat();
      }
      
      public function keyRisingEdge(key:Number) : Boolean
      {
         return Boolean(this.keyboardNow[key]) && !this.keyboardPrevious[key];
      }
      
      public function keyFallingEdge(key:Number) : Boolean
      {
         return !this.keyboardNow[key] && Boolean(this.keyboardPrevious[key]);
      }
      
      public function getPressedKeys() : Array
      {
         var inputs:Array = [];
         if(this.keyboard[Keyboard.UP])
         {
            inputs.push("U");
         }
         if(this.keyboard[Keyboard.DOWN])
         {
            inputs.push("D");
         }
         if(this.keyboard[Keyboard.LEFT])
         {
            inputs.push("L");
         }
         if(this.keyboard[Keyboard.RIGHT])
         {
            inputs.push("R");
         }
         if(this.keyboard[Keyboard.SPACE])
         {
            inputs.push("S");
         }
         return inputs;
      }
      
      public function truncateFrames(n:Number) : void
      {
         while(this.tasDataObject.data.scenes[this.scene].frames.length > n)
         {
            this.tasDataObject.data.scenes[this.scene].frames.pop();
         }
      }
      
      public function createFrame() : void
      {
         if(this.tasMode == "write")
         {
            this.truncateFrames(this.currentSceneFrame);
            this.tasDataObject.data.scenes[this.scene].frames.push({});
            this.tasDataObject.data.scenes[this.scene].frames[this.currentSceneFrame].events = new Array();
         }
      }
      
      public function writeInputsAsText(inputs:Array) : void
      {
         this.truncateFrames(this.currentSceneFrame + 1);
         this.tasDataObject.data.scenes[this.scene].frames[this.currentSceneFrame].inputTexts = inputs;
      }
      
      public function writeFrameData() : void
      {
         if(this.tasMode != "cutscene")
         {
            this.tasDataObject.data.scenes[this.scene].frames[this.currentSceneFrame].playerX = this.player.x;
            this.tasDataObject.data.scenes[this.scene].frames[this.currentSceneFrame].playerY = this.player.y;
         }
      }
      
      public function writeEvent(type:String, id:Number = 0) : void
      {
         var event:Object = {};
         if(this.tasMode == "write")
         {
            event.type = type;
            event.id = id;
            this.tasDataObject.data.scenes[this.scene].frames[this.currentSceneFrame].events.push(event);
         }
      }
      
      public function playerAtCheck(param1:Boolean) : void
      {
         var _loc2_:Number = NaN;
         this.moveReady = true;
         this.justGotItem = false;
         this.curCheck = this.g["c" + this.curCheck_num];
         if(this.level != 6)
         {
            this.resetCoins();
            this.resetKeys();
         }
         this.player.x = this.curCheck.x + this.curCheck.width / 2 + 1;
         this.player.y = this.curCheck.y + this.curCheck.height / 2 + 1;
         this.player.x = Math.floor(this.player.x);
         this.player.y = Math.floor(this.player.y);
         if(this.player.x >= this.mapRight - 10)
         {
            this.player.x -= 6;
         }
         else if(this.player.x <= this.mapLeft + 10)
         {
            this.player.x += 5;
         }
         this.speechMc.x = this.player.x;
         this.speechMc.y = this.player.y;
         this.speechMc.alpha = 0;
         this.player2.x = this.player.x;
         this.player2.y = this.player.y;
         this.player3.x = this.player.x;
         this.player3.y = this.player.y;
         this.player4.x = this.player.x;
         this.player4.y = this.player.y;
         if(param1)
         {
            this.playerFadingIn = true;
            this.player.alpha = this.playerResetFade1;
            if(this.motionTrailsOn)
            {
               this.player2.alpha = this.shadow1 * this.playerResetFade1;
               this.player3.alpha = this.shadow2 * this.playerResetFade1;
               this.player4.alpha = this.shadow3 * this.playerResetFade1;
            }
            this.curCheck.gotoAndPlay("blip");
         }
         else
         {
            this.player.alpha = 1;
            if(this.motionTrailsOn)
            {
               this.player2.alpha = this.shadow1;
               this.player3.alpha = this.shadow2;
               this.player4.alpha = this.shadow3;
            }
         }
         this.invincible = false;
         if(this.level > 0 && this.level < 6 && this.mapCoins[this.level][this.mapCol_num][this.mapRow].length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < this.mapCoins[this.level][this.mapCol_num][this.mapRow].length)
            {
               if(this.curCheck.hitTestObject(this.coinsMc["c" + _loc2_]) && this.coinsMc["c" + _loc2_].alpha == 1)
               {
                  this.mapCoins[this.level][this.mapCol_num][this.mapRow][_loc2_] = true;
                  this.mapCoins_temp[this.level][this.mapCol_num][this.mapRow][_loc2_] = true;
                  this.coinsMc["c" + _loc2_].alpha -= this.itemFade;
                  var _loc3_:con_7 = this;
                  var _loc4_:Number = _loc3_.coins + 1;
                  _loc3_.coins = _loc4_;
                  this.writeEvent("coin",_loc2_);
                  this.updateBars();
               }
               _loc2_++;
            }
         }
         if(this.level < 6)
         {
            _loc2_ = 0;
            while(_loc2_ < this.mapKeys[this.level].length)
            {
               if(this.mapKeys[this.level][_loc2_][0] == this.mapCol && this.mapKeys[this.level][_loc2_][1] == this.mapRow)
               {
                  if(this.curCheck.hitTestObject(this.keysMc["k" + _loc2_].hit) && this.keysMc["k" + _loc2_].alpha == 1)
                  {
                     this.keysMc["k" + _loc2_].alpha -= this.itemFade;
                     this.mapKeys[this.level][_loc2_][4] = true;
                     this.mapKeys_temp[this.level][_loc2_][4] = true;
                     this.writeEvent("key",_loc2_);
                     if(this.mapKeys[this.level][_loc2_][2] == this.mapCol && this.mapKeys[this.level][_loc2_][3] == this.mapRow)
                     {
                        this.walls["d" + _loc2_].gotoAndStop("open");
                        this.getWallTiles();
                        if(this.g.white.currentFrame == 1)
                        {
                           this.walls["d" + _loc2_].gotoAndPlay(2);
                        }
                        else
                        {
                           this.keysMc["k" + _loc2_].alpha = 0;
                        }
                     }
                     else if(this.g.white.currentFrame == 1)
                     {
                        this.startDoorOpenCut(_loc2_,false);
                     }
                     else
                     {
                        this.keysMc["k" + _loc2_].alpha = 0;
                     }
                  }
               }
               _loc2_++;
            }
         }
         this.saveGame();
      }
      
      public function playerFadeIn() : void
      {
         if(!this.doorOpenCutOn && !this.doorOpenCutOn_gold)
         {
            if(this.player.alpha < 1 && this.moveReady && this.playerFadingIn)
            {
               this.player.alpha *= this.playerResetFade2;
               if(this.motionTrailsOn)
               {
                  this.player2.alpha *= this.playerResetFade2;
                  this.player3.alpha *= this.playerResetFade2;
                  this.player4.alpha *= this.playerResetFade2;
               }
            }
            else if(this.player.alpha >= 1 && this.moveReady && this.playerFadingIn)
            {
               this.playerFadingIn = false;
               this.player.alpha = 1;
               if(this.motionTrailsOn)
               {
                  this.player2.alpha = this.shadow1;
                  this.player3.alpha = this.shadow2;
                  this.player4.alpha = this.shadow3;
               }
            }
         }
      }
      
      public function initEnemiesStop() : void
      {
         var _loc1_:Number = 0;
         var _loc2_:Number = 0;
         var _loc3_:Number = 0;
         this.enemiesStop = new Array(this.enemies);
         this.enemies2Stop = new Array(this.enemies2);
         this.enemies3Stop = new Array(this.enemies3);
         this.enemies4Stop = new Array(this.enemies4);
         _loc1_ = 0;
         while(_loc1_ < 100)
         {
            if(!this.enemies["p" + _loc1_])
            {
               break;
            }
            this.enemiesStop.push(this.enemies["p" + _loc1_]);
            this.enemies2Stop.push(this.enemies2["p" + _loc1_]);
            this.enemies3Stop.push(this.enemies3["p" + _loc1_]);
            this.enemies4Stop.push(this.enemies4["p" + _loc1_]);
            _loc2_ = 0;
            while(_loc2_ < 100)
            {
               if(!this.enemies["p" + _loc1_]["p" + _loc2_])
               {
                  break;
               }
               this.enemiesStop.push(this.enemies["p" + _loc1_]["p" + _loc2_]);
               this.enemies2Stop.push(this.enemies2["p" + _loc1_]["p" + _loc2_]);
               this.enemies3Stop.push(this.enemies3["p" + _loc1_]["p" + _loc2_]);
               this.enemies4Stop.push(this.enemies4["p" + _loc1_]["p" + _loc2_]);
               _loc3_ = 0;
               while(_loc3_ < 100)
               {
                  if(!this.enemies["p" + _loc1_]["p" + _loc2_]["p" + _loc3_])
                  {
                     break;
                  }
                  this.enemiesStop.push(this.enemies["p" + _loc1_]["p" + _loc2_]["p" + _loc3_]);
                  this.enemies2Stop.push(this.enemies2["p" + _loc1_]["p" + _loc2_]["p" + _loc3_]);
                  this.enemies3Stop.push(this.enemies3["p" + _loc1_]["p" + _loc2_]["p" + _loc3_]);
                  this.enemies4Stop.push(this.enemies4["p" + _loc1_]["p" + _loc2_]["p" + _loc3_]);
                  _loc3_++;
               }
               _loc2_++;
            }
            _loc1_++;
         }
         this.initEnemyShadow();
      }
      
      public function initEnemyShadow() : void
      {
         var _loc1_:Number = 0;
         while(_loc1_ < this.enemiesStop.length)
         {
            this.enemiesStop[_loc1_].gotoAndPlay(0);
            this.enemies2Stop[_loc1_].gotoAndPlay(this.enemies2Stop[_loc1_].totalFrames);
            this.enemies3Stop[_loc1_].gotoAndPlay(this.enemies3Stop[_loc1_].totalFrames - 1);
            this.enemies4Stop[_loc1_].gotoAndPlay(this.enemies4Stop[_loc1_].totalFrames - 2);
            _loc1_++;
         }
         this.initEnemies();
      }
      
      public function initEnemies() : void
      {
         if(this.motionTrailsOn)
         {
            this.enemies2.alpha = this.shadow1;
            this.enemies3.alpha = this.shadow2;
            this.enemies4.alpha = this.shadow3;
         }
         this.hideSpeech();
      }
      
      public function setEnemiesAtFrame(f:Number) : void
      {
         var t:Number = 0;
         var i:Number = 0;
         while(i < this.enemiesStop.length)
         {
            t = Number(this.enemiesStop[i].totalFrames);
            this.enemiesStop[i].gotoAndStop(this.remainder(f,t) + 1);
            this.enemies2Stop[i].gotoAndStop(this.remainder(f - 1,t) + 1);
            this.enemies3Stop[i].gotoAndStop(this.remainder(f - 2,t) + 1);
            this.enemies4Stop[i].gotoAndStop(this.remainder(f - 3,t) + 1);
            i++;
         }
      }
      
      public function remainder(n:Number, d:Number) : *
      {
         while(n < 0)
         {
            n += d;
         }
         return n % d;
      }
      
      public function min(a:Number, b:Number) : *
      {
         if(a < b)
         {
            return a;
         }
         return b;
      }
      
      public function max(a:Number, b:Number) : *
      {
         if(a > b)
         {
            return a;
         }
         return b;
      }
      
      public function updateHitArea() : void
      {
         this.hitAreaArray = [];
         var i:* = 0;
         var j:* = 0;
         var x:* = 0;
         var y:* = 0;
         while(i < this.hitAreaI)
         {
            this.hitAreaArray.push([]);
            j = 0;
            while(j < this.hitAreaJ)
            {
               x = this.player.x + this.hitAreaX + i * this.hitAreaDX;
               y = this.player.y + this.hitAreaY + j * this.hitAreaDY;
               this.hitAreaArray[i].push(this.enemies.hitTestPoint(x,y,true));
               var _loc5_:con_7 = this;
               var _loc6_:Number = Number(_loc5_.updateHitAreaRunCount) + 1;
               _loc5_.updateHitAreaRunCount = _loc6_;
               j++;
            }
            i++;
         }
      }
      
      public function drawHitArea() : void
      {
         var i:* = 0;
         var j:* = 0;
         var x:* = 0;
         var y:* = 0;
         while(i < this.hitAreaArray.length)
         {
            j = 0;
            while(j < this.hitAreaArray[i].length)
            {
               x = this.player.x + this.hitAreaX + i * this.hitAreaDX;
               y = this.player.y + this.hitAreaY + j * this.hitAreaDY;
               if(this.hitAreaArray[i][j])
               {
                  this.bars.graphics.beginFill(16733440,0.5);
               }
               else
               {
                  this.bars.graphics.beginFill(8421504,0.2);
               }
               this.bars.graphics.drawRect(x - 450,y - 300,1,1);
               j++;
            }
            i++;
         }
      }
      
      public function getGridReferenceMin(x:*, minx:*, maxx:*, dx:*) : Number
      {
         var x1:* = x;
         while(x1 > minx)
         {
            x1 -= dx;
         }
         while(x1 < minx)
         {
            x1 += dx;
         }
         return x1;
      }
      
      public function getGridReferenceMax(x:*, minx:*, maxx:*, dx:*) : Number
      {
         var x1:* = x;
         while(x1 < maxx)
         {
            x1 += dx;
         }
         while(x1 > maxx)
         {
            x1 -= dx;
         }
         return x1;
      }
      
      public function updateHitGrid() : void
      {
         var minx:* = undefined;
         var maxx:* = undefined;
         var miny:* = undefined;
         var maxy:* = undefined;
         var I:* = undefined;
         var J:* = undefined;
         this.hitGridArray = [];
         var i:* = 0;
         var j:* = 0;
         var x:* = 0;
         var y:* = 0;
         minx = this.getGridReferenceMin(this.hitGridX,0,1000,this.hitGridDX);
         maxx = this.getGridReferenceMax(this.hitGridX,0,1000,this.hitGridDX);
         miny = this.getGridReferenceMin(this.hitGridY,0,600,this.hitGridDY);
         maxy = this.getGridReferenceMax(this.hitGridY,0,600,this.hitGridDY);
         I = Math.floor((maxx - minx) / this.hitGridDX);
         J = Math.floor((maxy - miny) / this.hitGridDY);
         while(i < I)
         {
            this.hitGridArray.push([]);
            j = 0;
            while(j < J)
            {
               x = minx + i * this.hitGridDX;
               y = miny + j * this.hitGridDY;
               this.hitGridArray[i].push(this.enemies.hitTestPoint(x,y,true));
               j++;
            }
            i++;
         }
      }
      
      public function drawHitGrid() : void
      {
         var minx:* = undefined;
         var maxx:* = undefined;
         var miny:* = undefined;
         var maxy:* = undefined;
         var I:* = undefined;
         var J:* = undefined;
         var i:* = 0;
         var j:* = 0;
         var x:* = 0;
         var y:* = 0;
         minx = this.getGridReferenceMin(this.hitGridX,0,1000,this.hitGridDX);
         maxx = this.getGridReferenceMax(this.hitGridX,0,1000,this.hitGridDX);
         miny = this.getGridReferenceMin(this.hitGridY,0,600,this.hitGridDY);
         maxy = this.getGridReferenceMax(this.hitGridY,0,600,this.hitGridDY);
         I = Math.floor((maxx - minx) / this.hitGridDX);
         J = Math.floor((maxy - miny) / this.hitGridDY);
         if(this.hitGridArray.length == 0)
         {
            this.updateHitGrid();
         }
         while(i < I)
         {
            j = 0;
            while(j < J)
            {
               x = minx + i * this.hitGridDX;
               y = miny + j * this.hitGridDY;
               if(this.hitGridArray[i][j])
               {
                  this.bars.graphics.beginFill(16711680);
               }
               else
               {
                  this.bars.graphics.beginFill(65280);
               }
               this.bars.graphics.drawRect(x - 450,y - 300,1,1);
               j++;
            }
            i++;
         }
      }
      
      public function drawPlayerHitPoints() : void
      {
         var i:* = 0;
         var dx:* = -9;
         var dy:* = -9;
         var x:* = 0;
         var y:* = 0;
         this.halfHitPoints = this.getHitPoints();
         if(!this.fullHitPoints)
         {
            this.fullHitPoints = this.getHitPoints();
         }
         while(dx < 10)
         {
            dy = -9;
            while(dy < 10)
            {
               x = this.player.x + dx;
               y = this.player.y + dy;
               if(this.fullHitPoints[i])
               {
                  this.bars.graphics.beginFill(16711680);
               }
               else if(this.halfHitPoints[i])
               {
                  this.bars.graphics.beginFill(65280);
               }
               else
               {
                  this.bars.graphics.beginFill(65280);
               }
               this.bars.graphics.drawRect(x - 450,y - 300,1,1);
               dy += 9;
               i++;
            }
            dx += 9;
         }
      }
      
      public function setPlayerColor(p:*) : void
      {
         var f:* = 0;
         this.playerColor = p;
         if(this.inMainGame)
         {
            this.player.gotoAndStop(this.playerColor);
            this.player2.gotoAndStop(this.playerColor);
            this.player3.gotoAndStop(this.playerColor);
            this.player4.gotoAndStop(this.playerColor);
            if(this.playerColor == 6)
            {
               f = Math.floor(Math.random() * this.player.rainbow.totalFrames + 1);
               this.player.rainbow.gotoAndStop(f);
               this.player2.rainbow.gotoAndStop(f);
               this.player3.rainbow.gotoAndStop(f);
               this.player4.rainbow.gotoAndStop(f);
            }
         }
         else if(this.g.tip)
         {
            this.g.tip.square.gotoAndStop(this.playerColor);
            if(this.playerColor == 6)
            {
               f = Math.floor(Math.random() * this.g.tip.square.rainbow.totalFrames + 1);
               this.g.tip.square.rainbow.gotoAndStop(f);
            }
         }
         this.saveGame();
         this.saveDataObject.flush();
      }
      
      public function setPlayerAtFrame(f:Number) : void
      {
         var scene:Number = Number(this.scene);
         this.player.x = this.tasDataObject.data.scenes[scene].frames[f].playerX;
         this.player.y = this.tasDataObject.data.scenes[scene].frames[f].playerY;
         this.speechMc.x = this.player.x;
         this.speechMc.y = this.player.y;
         this.player2.x = this.tasDataObject.data.scenes[scene].frames[f].playerX;
         this.player2.y = this.tasDataObject.data.scenes[scene].frames[f].playerY;
         this.speechMc.x = this.player.x;
         this.speechMc.y = this.player.y;
         if(f == 0 && scene > 0)
         {
            if(this.tasDataObject.data.scenes[scene - 1].inMainGame)
            {
               scene--;
               f = this.tasDataObject.data.scenes[scene].frames.length - 1;
            }
         }
         else if(f > 0)
         {
            f--;
         }
         this.player3.x = this.tasDataObject.data.scenes[scene].frames[f].playerX;
         this.player3.y = this.tasDataObject.data.scenes[scene].frames[f].playerY;
         if(f == 0 && scene > 0)
         {
            if(this.tasDataObject.data.scenes[scene - 1].inMainGame)
            {
               scene--;
               f = this.tasDataObject.data.scenes[scene].frames.length - 1;
            }
         }
         else if(f > 0)
         {
            f--;
         }
         this.player4.x = this.tasDataObject.data.scenes[scene].frames[f].playerX;
         this.player4.y = this.tasDataObject.data.scenes[scene].frames[f].playerY;
      }
      
      public function progressPlayerTrails() : *
      {
         this.player4.x = this.player3.x;
         this.player4.y = this.player3.y;
         this.player3.x = this.player2.x;
         this.player3.y = this.player2.y;
         this.player2.x = this.player.x;
         this.player2.y = this.player.y;
      }
      
      public function die() : void
      {
         if(!this.gamePaused && !this.invincible)
         {
            if(this.finalCutsceneOn)
            {
               this.finalCutsceneOn = false;
               this.finalCutscene_timer = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(0))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
            }
            this.moveReady = false;
            this.player.alpha = 1 - this.dieFadeSpeed;
            this.playSfx(this.sfx_die);
            this.player2.alpha = 0;
            this.player3.alpha = 0;
            this.player4.alpha = 0;
         }
      }
      
      public function playSfx(param1:Object) : void
      {
         if(!this.mute_sfx && !(param1 == this.sfx_check && this.curCheck_num == this.levelFinishes[this.level][2] && this.mapCol == this.levelFinishes[this.level][0] && this.mapRow == this.levelFinishes[this.level][1]))
         {
            if(this.g.white.currentFrame == 1 && (!this.justPlayedSfx || param1 != this.soundThatWasJustPlayed))
            {
               this.justPlayedSfx = true;
               this.soundThatWasJustPlayed = param1;
               this.sfxChannel = param1.play();
            }
         }
      }
      
      public function initSfx() : void
      {
         this.sfxChannel = this.sfx_blank.play();
      }
      
      public function playMusic() : void
      {
         if(!this.mute_music)
         {
            this.musicChannel = this.music.play(0,9999);
         }
      }
      
      public function stopMusic() : void
      {
         this.musicChannel.stop();
      }
      
      public function updateGameState() : void
      {
         if(this.progressForwards && !this.progressForwardsPrevious)
         {
            this.gameStart();
         }
         else if(!this.progressForwards && this.progressForwardsPrevious)
         {
            this.gameStop();
         }
      }
      
      public function gameStop() : void
      {
         var _loc1_:Number = NaN;
         if(!this.gamePaused && !this.wonGame && (this.nameToSend == "placeholder123" && this.scoreToSend == 1234567))
         {
            if(this.inMainGame)
            {
               this.moveReady = false;
               if(this.playerColor == 6)
               {
                  this.player.rainbow.stop();
                  this.player2.rainbow.stop();
                  this.player3.rainbow.stop();
                  this.player4.rainbow.stop();
               }
               _loc1_ = 0;
               while(_loc1_ < this.enemiesStop.length)
               {
                  this.enemiesStop[_loc1_].stop();
                  this.enemies2Stop[_loc1_].stop();
                  this.enemies3Stop[_loc1_].stop();
                  this.enemies4Stop[_loc1_].stop();
                  _loc1_++;
               }
               if(this.level == 5 && this.g.paint)
               {
                  this.g.paint.stop();
               }
               if(this.level > 0 && this.level < 6)
               {
                  if(!this.doorOpenCutOn && !this.doorOpenCutOn_gold)
                  {
                     _loc1_ = 0;
                     while(_loc1_ < this.mapCoins[this.level][this.mapCol_num][this.mapRow].length)
                     {
                        this.coinsMc["c" + _loc1_].stop();
                        _loc1_++;
                     }
                  }
                  else if(this.doorOpenCutOn && this.doorOpenCutTimer <= this.doorOpenCutTimer_total - 10)
                  {
                     _loc1_ = 0;
                     while(_loc1_ < this.mapCoins[this.level][this.enumerateMapCol_any(this.mapKeys[this.level][this.doorOpenCutKey][2])][this.mapKeys[this.level][this.doorOpenCutKey][3]].length)
                     {
                        this.coinsMc["c" + _loc1_].stop();
                        _loc1_++;
                     }
                  }
                  else if(this.doorOpenCutOn_gold && this.doorOpenCutTimer <= this.doorOpenCutTimer_total - 10)
                  {
                     _loc1_ = 0;
                     while(_loc1_ < this.mapCoins[this.level][this.enumerateMapCol_any(this.levelFinishes[this.level][0])][this.levelFinishes[this.level][1]].length)
                     {
                        this.coinsMc["c" + _loc1_].stop();
                        _loc1_++;
                     }
                  }
                  if(!this.doorOpenCutOn && !this.doorOpenCutOn_gold)
                  {
                     _loc1_ = 0;
                     while(_loc1_ < this.mapKeys[this.level].length)
                     {
                        if(this.mapKeys[this.level][_loc1_][0] == this.mapCol && this.mapKeys[this.level][_loc1_][1] == this.mapRow && !this.mapKeys[this.level][_loc1_][4])
                        {
                           this.keysMc["k" + _loc1_].stop();
                        }
                        _loc1_++;
                     }
                  }
                  else if(this.doorOpenCutOn && this.doorOpenCutTimer <= this.doorOpenCutTimer_total - 10)
                  {
                     _loc1_ = 0;
                     while(_loc1_ < this.mapKeys[this.level].length)
                     {
                        if(this.mapKeys[this.level][_loc1_][0] == this.mapKeys[this.level][this.doorOpenCutKey][2] && this.mapKeys[this.level][_loc1_][1] == this.mapKeys[this.level][this.doorOpenCutKey][3] && !this.mapKeys[this.level][_loc1_][4])
                        {
                           this.keysMc["k" + _loc1_].stop();
                        }
                        _loc1_++;
                     }
                  }
                  else if(this.doorOpenCutOn_gold && this.doorOpenCutTimer <= this.doorOpenCutTimer_total - 10)
                  {
                     _loc1_ = 0;
                     while(_loc1_ < this.mapKeys[this.level].length)
                     {
                        if(this.mapKeys[this.level][_loc1_][0] == this.levelFinishes[this.level][0] && this.mapKeys[this.level][_loc1_][1] == this.levelFinishes[this.level][1] && !this.mapKeys[this.level][_loc1_][4])
                        {
                           this.keysMc["k" + _loc1_].stop();
                        }
                        _loc1_++;
                     }
                  }
               }
               if(this.level == 0)
               {
                  _loc1_ = 0;
                  while(_loc1_ < 10)
                  {
                     this.g.titleMc.fire["f" + _loc1_].stop();
                     _loc1_++;
                  }
               }
               if(this.level != 6)
               {
                  if(!this.doorOpenCutOn && !this.doorOpenCutOn_gold)
                  {
                     _loc1_ = 0;
                     while(_loc1_ < this.mapKeys[this.level].length)
                     {
                        if(this.mapKeys[this.level][_loc1_][2] == this.mapCol && this.mapKeys[this.level][_loc1_][3] == this.mapRow && this.walls["d" + _loc1_].currentFrame != 1 && this.walls["d" + _loc1_].currentFrame != this.doorOpenFrame)
                        {
                           this.walls["d" + _loc1_].stop();
                        }
                        _loc1_++;
                     }
                  }
                  else if(this.doorOpenCutOn && this.doorOpenCutTimer <= this.doorOpenCutTimer_total - 10)
                  {
                     if(this.walls["d" + this.doorOpenCutKey].currentFrame != 1 && this.walls["d" + this.doorOpenCutKey].currentFrame != this.doorOpenFrame)
                     {
                        this.walls["d" + this.doorOpenCutKey].stop();
                     }
                  }
                  if(this.walls.gd && this.walls.gd.currentFrame != 1 && this.walls.gd.currentFrame != this.walls.gd.totalFrames)
                  {
                     this.walls.gd.stop();
                  }
               }
               if(this.level > 0 && this.level < 6)
               {
                  _loc1_ = 0;
                  while(_loc1_ < this.maxChecks)
                  {
                     if(this.g["c" + _loc1_] && this.g["c" + _loc1_].currentFrame != 1)
                     {
                        this.g["c" + _loc1_].stop();
                     }
                     _loc1_++;
                  }
               }
               else if(this.level == 6)
               {
                  if(this.g.c0.currentFrame != 1)
                  {
                     this.g.c0.stop();
                  }
                  else if(this.g.cSubmit.currentFrame != 1)
                  {
                     this.g.cSubmit.stop();
                  }
                  else if(this.g.cMenu.currentFrame != 1)
                  {
                     this.g.cMenu.stop();
                  }
               }
               else if(this.g.c0.currentFrame != 1)
               {
                  this.g.c0.stop();
               }
               else if(this.g.cNewGame.currentFrame != 1)
               {
                  this.g.cNewGame.stop();
               }
               else if(this.g.cContinue.currentFrame != 1)
               {
                  this.g.cContinue.stop();
               }
               else if(this.g.cPlayMoreGames.currentFrame != 1)
               {
                  this.g.cPlayMoreGames.stop();
               }
               else if(this.g.cSnubbyLand.currentFrame != 1)
               {
                  this.g.cSnubbyLand.stop();
               }
               else if(this.g.cHighscores.currentFrame != 1)
               {
                  this.g.cHighscores.stop();
               }
               if(this.g.white.currentFrame != 1 && false)
               {
                  this.g.white.stop();
               }
            }
            else if(this.g.tip && this.playerColor == 6)
            {
               this.g.tip.square.rainbow.stop();
            }
         }
      }
      
      public function gamePause() : void
      {
         if(!this.gamePaused && !this.wonGame && (this.nameToSend == "placeholder123" && this.scoreToSend == 1234567))
         {
            this.bars.gotoAndStop(2);
            this.initMenu();
            this.gameStop();
            this.gamePaused = true;
         }
      }
      
      public function gameStart() : void
      {
         var _loc1_:Number = NaN;
         this.focusOnGame();
         if(this.inMainGame)
         {
            if((this.doorOpenCutTimer >= 60 || !this.doorOpenCutOn && !this.doorOpenCutOn_gold) && (this.player.alpha == 1 || this.playerFadingIn))
            {
               this.moveReady = true;
            }
            if(this.playerColor == 6)
            {
               this.player.rainbow.play();
               this.player2.rainbow.play();
               this.player3.rainbow.play();
               this.player4.rainbow.play();
            }
            _loc1_ = 0;
            while(_loc1_ < this.enemiesStop.length)
            {
               this.enemiesStop[_loc1_].play();
               this.enemies2Stop[_loc1_].play();
               this.enemies3Stop[_loc1_].play();
               this.enemies4Stop[_loc1_].play();
               _loc1_++;
            }
            if(this.level == 5 && this.g.paint)
            {
               this.g.paint.play();
            }
            if(this.level > 0 && this.level < 6)
            {
               if(!this.doorOpenCutOn && !this.doorOpenCutOn_gold)
               {
                  _loc1_ = 0;
                  while(_loc1_ < this.mapCoins[this.level][this.mapCol_num][this.mapRow].length)
                  {
                     this.coinsMc["c" + _loc1_].play();
                     _loc1_++;
                  }
               }
               else if(this.doorOpenCutOn && this.doorOpenCutTimer <= this.doorOpenCutTimer_total - 10)
               {
                  _loc1_ = 0;
                  while(_loc1_ < this.mapCoins[this.level][this.enumerateMapCol_any(this.mapKeys[this.level][this.doorOpenCutKey][2])][this.mapKeys[this.level][this.doorOpenCutKey][3]].length)
                  {
                     this.coinsMc["c" + _loc1_].play();
                     _loc1_++;
                  }
               }
               else if(this.doorOpenCutOn_gold && this.doorOpenCutTimer <= this.doorOpenCutTimer_total - 10)
               {
                  _loc1_ = 0;
                  while(_loc1_ < this.mapCoins[this.level][this.enumerateMapCol_any(this.levelFinishes[this.level][0])][this.levelFinishes[this.level][1]].length)
                  {
                     this.coinsMc["c" + _loc1_].play();
                     _loc1_++;
                  }
               }
               if(!this.doorOpenCutOn && !this.doorOpenCutOn_gold)
               {
                  _loc1_ = 0;
                  while(_loc1_ < this.mapKeys[this.level].length)
                  {
                     if(this.mapKeys[this.level][_loc1_][0] == this.mapCol && this.mapKeys[this.level][_loc1_][1] == this.mapRow && !this.mapKeys[this.level][_loc1_][4])
                     {
                        this.keysMc["k" + _loc1_].play();
                     }
                     _loc1_++;
                  }
               }
               else if(this.doorOpenCutOn && this.doorOpenCutTimer <= this.doorOpenCutTimer_total - 10)
               {
                  _loc1_ = 0;
                  while(_loc1_ < this.mapKeys[this.level].length)
                  {
                     if(this.mapKeys[this.level][_loc1_][0] == this.mapKeys[this.level][this.doorOpenCutKey][2] && this.mapKeys[this.level][_loc1_][1] == this.mapKeys[this.level][this.doorOpenCutKey][3] && !this.mapKeys[this.level][_loc1_][4])
                     {
                        this.keysMc["k" + _loc1_].play();
                     }
                     _loc1_++;
                  }
               }
               else if(this.doorOpenCutOn_gold && this.doorOpenCutTimer <= this.doorOpenCutTimer_total - 10)
               {
                  _loc1_ = 0;
                  while(_loc1_ < this.mapKeys[this.level].length)
                  {
                     if(this.mapKeys[this.level][_loc1_][0] == this.levelFinishes[this.level][0] && this.mapKeys[this.level][_loc1_][1] == this.levelFinishes[this.level][1] && !this.mapKeys[this.level][_loc1_][4])
                     {
                        this.keysMc["k" + _loc1_].play();
                     }
                     _loc1_++;
                  }
               }
            }
            if(this.level == 0)
            {
               _loc1_ = 0;
               while(_loc1_ < 10)
               {
                  this.g.titleMc.fire["f" + _loc1_].play();
                  _loc1_++;
               }
            }
            if(this.level != 6)
            {
               if(!this.doorOpenCutOn && !this.doorOpenCutOn_gold)
               {
                  _loc1_ = 0;
                  while(_loc1_ < this.mapKeys[this.level].length)
                  {
                     if(this.mapKeys[this.level][_loc1_][2] == this.mapCol && this.mapKeys[this.level][_loc1_][3] == this.mapRow && this.walls["d" + _loc1_].currentFrame != 1 && this.walls["d" + _loc1_].currentFrame != this.doorOpenFrame)
                     {
                        this.walls["d" + _loc1_].play();
                     }
                     _loc1_++;
                  }
               }
               else if(this.doorOpenCutOn && this.doorOpenCutTimer <= this.doorOpenCutTimer_total - 10)
               {
                  if(this.walls["d" + this.doorOpenCutKey].currentFrame != 1 && this.walls["d" + this.doorOpenCutKey].currentFrame != this.doorOpenFrame)
                  {
                     this.walls["d" + this.doorOpenCutKey].play();
                  }
               }
               if(this.walls.gd && this.walls.gd.currentFrame != 1 && this.walls.gd.currentFrame != this.doorOpenFrame)
               {
                  this.walls.gd.play();
               }
            }
            if(this.level > 0)
            {
               _loc1_ = 0;
               while(_loc1_ < this.maxChecks)
               {
                  if(this.g["c" + _loc1_] && this.g["c" + _loc1_].currentFrame != 1)
                  {
                     this.g["c" + _loc1_].play();
                  }
                  _loc1_++;
               }
            }
            else if(this.level == 6)
            {
               if(this.g.c0.currentFrame != 1)
               {
                  this.g.c0.play();
               }
               else if(this.g.cSubmit.currentFrame != 1)
               {
                  this.g.cSubmit.play();
               }
               else if(this.g.cMenu.currentFrame != 1)
               {
                  this.g.cMenu.play();
               }
            }
            else if(this.g.c0.currentFrame != 1)
            {
               this.g.c0.play();
            }
            else if(this.g.cNewGame.currentFrame != 1)
            {
               this.g.cNewGame.play();
            }
            else if(this.g.cContinue.currentFrame != 1)
            {
               this.g.cContinue.play();
            }
            else if(this.g.cPlayMoreGames.currentFrame != 1)
            {
               this.g.cPlayMoreGames.play();
            }
            else if(this.g.cSnubbyLand.currentFrame != 1)
            {
               this.g.cSnubbyLand.play();
            }
            else if(this.g.cHighscores.currentFrame != 1)
            {
               this.g.cHighscores.play();
            }
            if(this.g.white.currentFrame != 1)
            {
               this.g.white.play();
            }
         }
         else if(this.g.tip && this.playerColor == 6)
         {
            this.g.tip.square.rainbow.play();
         }
      }
      
      public function gameUnpause() : void
      {
         this.gamePaused = false;
         this.removeMenu();
         this.bars.gotoAndStop(1);
         this.focusOnGame();
      }
      
      public function loseFocus(param1:Event) : void
      {
         if(this.level > 0 && this.level < 6)
         {
            this.gamePause();
         }
      }
      
      public function buttonClick(param1:MouseEvent) : void
      {
         if(param1.currentTarget == this.credits)
         {
            if(this.credits.currentFrame == 1)
            {
               this.playSfx(this.sfx_select);
               this.goUrl(this.url_snubbyLand);
            }
            else if(this.credits.currentFrame == 2)
            {
               this.playSfx(this.sfx_select);
               this.goUrl(this.url_music);
            }
            else if(this.credits.currentFrame == 3)
            {
               this.playSfx(this.sfx_select);
               this.goUrl(this.url_sponsor);
            }
         }
         else if(param1.currentTarget == this.bars.menuButton)
         {
            this.playSfx(this.sfx_select);
            if(!this.gamePaused)
            {
               this.gamePause();
            }
            else
            {
               this.gameUnpause();
            }
         }
         else if(param1.currentTarget == this.bars.sponsorButton)
         {
            this.playSfx(this.sfx_select);
            this.goUrl(this.url_sponsor);
         }
         else if(param1.currentTarget == this.bars.snubbyLandButton)
         {
            this.playSfx(this.sfx_select);
            this.goUrl(this.url_snubbyLand);
         }
         else if(param1.currentTarget == this.g.tip.playGameButton)
         {
            this.tasMode = "write";
            this.currentSceneFrame = 0;
            this.createFrame();
            if(this.curTip == "1a")
            {
               this.curTip = "1b";
               this.writeInputsAsText([]);
               var _loc2_:con_7 = this;
               var _loc3_:Number = Number(_loc2_.currentSceneFrame) + 1;
               _loc2_.currentSceneFrame = _loc3_;
               this.createFrame();
               this.writeFrameData();
               this.writeInputsAsText(["S"]);
               this.goToNextScene("doubleTip");
               this.writeFrameData();
               this.g.tip.playGameButton.removeEventListener(MouseEvent.CLICK,this.buttonClick);
               this.g.tip.playGameButton.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover);
               this.g.tip.playGameButton.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave);
               this.g.tip.gotoAndStop(2);
               this.playSfx(this.sfx_select);
               this.g.tip.playGameButton.buttonMode = true;
               this.g.tip.playGameButton.gotoAndStop(1);
               this.g.tip.playGameButton.addEventListener(MouseEvent.CLICK,this.buttonClick);
               this.g.tip.playGameButton.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover);
               this.g.tip.playGameButton.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave);
               this.focusOnGame();
            }
            else if(this.curTip == "1b")
            {
               this.curTip = null;
               this.writeInputsAsText([]);
               _loc2_ = this;
               _loc3_ = Number(_loc2_.currentSceneFrame) + 1;
               _loc2_.currentSceneFrame = _loc3_;
               this.createFrame();
               this.writeFrameData();
               this.writeInputsAsText(["S"]);
               this.startLevel();
               this.writeFrameData();
            }
            else
            {
               this.writeInputsAsText(["S"]);
               this.startLevel();
               this.writeFrameData();
            }
         }
      }
      
      public function buttonHover(param1:MouseEvent) : void
      {
         if(param1.currentTarget == this.credits)
         {
            this.credits.shine.alpha = 1;
         }
         else if(param1.currentTarget == this.bars.menuButton)
         {
            this.bars.menuButton.gotoAndStop(2);
         }
         else if(param1.currentTarget == this.bars.sponsorButton)
         {
            this.bars.sponsorButton.gotoAndStop(2);
         }
         else if(param1.currentTarget == this.bars.snubbyLandButton)
         {
            this.bars.snubbyLandButton.gotoAndStop(2);
         }
         else if(param1.currentTarget == this.g.tip.playGameButton)
         {
            this.g.tip.playGameButton.gotoAndStop(2);
         }
      }
      
      public function buttonLeave(param1:MouseEvent) : void
      {
         if(param1.currentTarget == this.credits)
         {
            this.credits.shine.alpha = this.creditsAlpha;
         }
         else if(param1.currentTarget == this.bars.menuButton)
         {
            this.bars.menuButton.gotoAndStop(1);
         }
         else if(param1.currentTarget == this.bars.sponsorButton)
         {
            this.bars.sponsorButton.gotoAndStop(1);
         }
         else if(param1.currentTarget == this.bars.snubbyLandButton)
         {
            this.bars.snubbyLandButton.gotoAndStop(1);
         }
         else if(param1.currentTarget == this.g.tip.playGameButton)
         {
            this.g.tip.playGameButton.gotoAndStop(1);
         }
      }
      
      public function goUrl(param1:URLRequest) : void
      {
         navigateToURL(param1,"_blank");
      }
      
      public function debugLog(s:String) : void
      {
         this.debugMessage = s;
         this.debugMessageTime = this.framesSinceLaunch;
      }
      
      public function updateBars() : *
      {
         var a:Array = null;
         var p1:* = null;
         var p2:* = null;
         var p3:* = null;
         var p4:* = null;
         var p5:* = null;
         var p6:* = null;
         var p7:* = null;
         var p8:* = null;
         var p9:* = null;
         var p10:* = null;
         var p11:* = null;
         var p12:* = null;
         var p13:* = null;
         var p14:* = null;
         var p15:* = null;
         var p16:* = null;
         var p17:* = null;
         var p18:* = null;
         var col1:String = null;
         var col2:String = null;
         var col3:String = null;
         var i:Number = 0;
         var str1:String = "";
         if(this.barDisplay == 0)
         {
            this.bars.levelText.text = "Level:  " + this.level;
            if(this.level != 0 && this.inMainGame)
            {
               this.bars.levelText.text += " - " + this.mapCol + this.mapRow;
            }
            if(this.level == 6)
            {
               this.bars.levelText.text = "Level:  0";
            }
            if(this.coins < 0)
            {
               this.coins = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(0))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
            }
            this.bars.coinsText.htmlText = "Coins:  " + this.addCommas(this.coins) + " / " + this.addCommas(this.levelCoins[this.level]);
            if(this.level == 6)
            {
               this.bars.coinsText.htmlText = "Coins:  0 / 0";
            }
            this.bars.deathsText.text = "Deaths:  " + this.addCommas(this.deaths);
         }
         else if(this.barDisplay == 1)
         {
            this.bars.levelText.text = "Scene: " + String(this.scene + 1) + "/" + this.tasDataObject.data.scenes.length;
            this.bars.coinsText.htmlText = "Frame: " + String(this.currentSceneFrame) + "/" + (this.tasDataObject.data.scenes[this.scene].frames.length - 1);
            if(this.scene > 0)
            {
               this.bars.deathsText.text = "Last scene: " + this.tasDataObject.data.scenes[this.scene - 1].frames.length;
            }
            else
            {
               this.bars.deathsText.text = "Last scene: None";
            }
         }
         else if(this.barDisplay == 2)
         {
            this.bars.levelText.text = "Player: " + this.player.x + ", " + this.player.y;
            this.bars.coinsText.htmlText = "Alignment: " + String(this.player.x % 4) + ", " + String(this.player.y % 4);
            this.bars.deathsText.text = "Change: " + (this.player.x - this.playerPreviousX) + ", " + (this.player.y - this.playerPreviousY);
         }
         else if(this.barDisplay == 3)
         {
            this.bars.levelText.text = "Check: " + this.curCheck_mapCol + this.curCheck_mapRow + "-" + this.curCheck_num;
            this.bars.coinsText.htmlText = "";
            if(this.tasDataObject.data.scenes[this.scene].locked)
            {
               this.bars.deathsText.text = "LOCKED";
            }
            else
            {
               this.bars.deathsText.text = "Unlocked";
            }
         }
         else if(this.barDisplay == 4)
         {
            this.comment = "TAS DEBUG";
            this.bars.levelText.text = [this.getGridReferenceMin(50,0,100,9)];
            this.bars.coinsText.htmlText = [this.getGridReferenceMax(50,0,100,9)];
            this.bars.deathsText.text = [];
         }
         else if(this.barDisplay == 5)
         {
            this.comment = "TAS DEBUG";
            a = this.getHitPoints();
            col1 = this.getHitColumnSymbol([a[8],a[2],a[6]]);
            col2 = this.getHitColumnSymbol([a[3],a[0],a[4]]);
            col3 = this.getHitColumnSymbol([a[7],a[1],a[5]]);
            this.bars.levelText.text = [this.progressForwardsPrevious,this.progressForwards];
            this.bars.coinsText.htmlText = [this.playerTouchingEnemy()];
            this.bars.deathsText.text = [col1,col2,col3];
         }
         else if(this.barDisplay == 6)
         {
            this.comment = "TIPS DEBUG";
            if(!this.keyboard[Keyboard.SPACE])
            {
               this.keyboard[Keyboard.SPACE] = false;
            }
            this.bars.levelText.text = [this.skipTipDelay,this.keyboard[Keyboard.SPACE]];
            this.bars.coinsText.htmlText = "Frame: " + String(this.currentSceneFrame) + "/" + (this.tasDataObject.data.scenes[this.scene].frames.length - 1);
            this.bars.deathsText.text = "Scene: " + String(this.scene + 1) + "/" + this.tasDataObject.data.scenes.length;
         }
         else if(this.barDisplay == 7)
         {
            this.comment = "WON LEVEL DEBUG";
            this.bars.levelText.text = this.wonLevel;
            this.bars.coinsText.htmlText = this.wonLevelTimer;
            this.bars.deathsText.text = this.wonLevelTimer_total;
         }
         else if(this.barDisplay == 8)
         {
            this.comment = "CREDITS DEBUG";
            this.bars.levelText.text = [this.creditsTimer,this.creditsTimer_total];
            this.bars.coinsText.htmlText = [this.creditsFadeIn,this.creditsFadeOut];
            this.bars.deathsText.text = [this.creditsFade,this.creditsAlpha,this.credits.alpha];
         }
         else if(this.barDisplay == 9)
         {
            if(this.keysMc)
            {
               this.bars.levelText.text = "keys";
            }
            else
            {
               this.bars.levelText.text = "nokeys";
            }
            this.bars.coinsText.htmlText = "-";
            this.bars.deathsText.text = [this.level,this.mapCol,this.mapRow,this.inMainGame];
            this.bars.deathsText.text = "none";
            if(this.walls)
            {
               if(this.walls.d2)
               {
                  this.bars.deathsText.text = this.walls.d2.currentFrame;
               }
            }
         }
         else
         {
            this.bars.levelText.text = "";
            this.bars.coinsText.htmlText = "Bar " + this.barDisplay;
            this.bars.deathsText.text = "";
         }
      }
      
      public function addCommas(param1:*) : String
      {
         var _loc2_:* = param1 + "";
         var _loc3_:String = "";
         var _loc4_:Number = 1;
         var _loc5_:Number = 0;
         while(_loc2_.length >= _loc4_)
         {
            if(_loc5_ != 3)
            {
               _loc3_ = _loc2_.charAt(_loc2_.length - _loc4_) + _loc3_;
               _loc4_++;
               _loc5_++;
            }
            else
            {
               _loc3_ = "," + _loc3_;
               _loc5_ = 0;
            }
         }
         return _loc3_;
      }
      
      public function killCommas(param1:String) : String
      {
         return param1.split(",").join("");
      }
      
      public function winLevel(param1:Number) : void
      {
         this.simulateWinLevel();
         this.writeEvent("wonLevel");
         var _loc2_:con_7 = this;
         var _loc3_:Number = _loc2_.wonLevelTimer - 1;
         _loc2_.wonLevelTimer = _loc3_;
         this.playSfx(this.sfx_win);
      }
      
      public function simulateWinLevel() : void
      {
         this.wonLevel = true;
         this.invincible = true;
         if(this.speechBubblesOn)
         {
            this.wonLevelTimer = this.wonLevelTimer_total;
         }
         else
         {
            this.wonLevelTimer = Math.floor(this.wonLevelTimer_total / 2);
         }
      }
      
      public function nextLevel() : void
      {
         var _loc1_:con_7 = this;
         var _loc2_:Number = _loc1_.level + 1;
         _loc1_.level = _loc2_;
         this.inMainGame = false;
         this.g.gotoAndStop("tip");
         if(this.level == 1)
         {
            this.curTip = "1a";
            this.g.tip.gotoAndStop(this.level);
         }
         else
         {
            this.g.tip.gotoAndStop(this.level + 1);
         }
         this.goToNextScene("endLevel");
         this.wonLevel = false;
         this.invincible = false;
         this.moveReady = true;
         this.skipTipDelay = this.skipTipDelay_total;
         this.mapsDiscovered = new Array();
         if(this.level == 0)
         {
            this.credits.removeEventListener(MouseEvent.CLICK,this.buttonClick);
            this.credits.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover);
            this.credits.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave);
         }
         this.coins = 0;
         this.mapRow = 0;
         this.updateBars();
         this.playSfx(this.sfx_tip);
         if(this.level == 4)
         {
            this.g.bg.gotoAndStop(2);
         }
         else if(this.level == 5)
         {
            this.g.bg.gotoAndStop(3);
         }
         this.g.tip.square.gotoAndStop(this.playerColor);
         this.g.tip.playGameButton.buttonMode = true;
         this.g.tip.playGameButton.gotoAndStop(1);
         this.g.tip.playGameButton.addEventListener(MouseEvent.CLICK,this.buttonClick);
         this.g.tip.playGameButton.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover);
         this.g.tip.playGameButton.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave);
      }
      
      public function startLevel() : void
      {
         this.mapRow = this.levelStarts[this.level][1];
         this.mapCol = this.levelStarts[this.level][0];
         this.inMainGame = true;
         this.goToNextScene("startLevel");
         this.playSfx(this.sfx_select);
         this.enumerateMapCol();
         this.coins = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(0))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.g.gotoAndStop("l" + this.level + "_" + this.mapCol + this.mapRow);
         this.focusOnGame();
         this.getGameElements();
         this.updateBars();
         this.setCurCheck(this.g.c0);
         this.writeEvent("checkpoint",0);
         this.addMapDiscovered(this.levelStarts[this.level][0],this.levelStarts[this.level][1]);
         this.playerAtCheck(false);
         this.initEnemies();
         this.hideSpeech();
         this.initEnemiesStop();
         this.initCoins();
         this.initKeys();
         this.initPaint();
         this.getWallTiles();
         this.speechOn = false;
         this.delayedSpeechOn = false;
         this.dontShowGoldCutAgain = false;
         this.showSpeech(this.getMapSpeech());
         this.screenWipe();
         if(this.progressForwards)
         {
            this.gameStart();
         }
         else
         {
            this.gameStop();
         }
      }
      
      public function cheatToMap(param1:Number, param2:String, param3:Number, param4:Number) : void
      {
         this.level = param1;
         this.mapRow = param3;
         this.mapCol = param2;
         this.enumerateMapCol();
         this.g.gotoAndStop("l" + this.level + "_" + this.mapCol + this.mapRow);
         this.inMainGame = true;
         this.focusOnGame();
         this.getGameElements();
         this.updateBars();
         this.setCurCheck(this.g["c" + param4]);
         this.addMapDiscovered(param2,param3);
         this.playerAtCheck(false);
         this.initEnemies();
         this.hideSpeech();
         this.initEnemiesStop();
         this.initCoins();
         this.initKeys();
         this.initPaint();
         this.getWallTiles();
         this.speechOn = false;
         this.delayedSpeechOn = false;
         this.showSpeech(this.getMapSpeech());
         this.screenWipe();
      }
      
      public function showDeathsSpeech() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Boolean = false;
         _loc1_ = 0;
         while(_loc1_ < this.deathSpeeches.length)
         {
            if(this.deaths == this.deathSpeeches[_loc1_][0])
            {
               _loc2_ = true;
               break;
            }
            _loc1_++;
         }
         if(_loc2_)
         {
            this.showSpeech(this.deathSpeeches[_loc1_][1]);
         }
         else if(this.deaths % this.randomDeathsSpeechInterval == 0)
         {
            this.showSpeech(this.randomDeathSpeeches[Math.floor(Math.random() * this.randomDeathSpeeches.length)]);
         }
      }
      
      public function focusOnGame() : void
      {
         stage.focus = this.g;
         stage.focus = null;
      }
      
      public function screenWipe() : void
      {
         this.g.white.gotoAndPlay("shine");
      }
      
      public function contextMenuClick(param1:ContextMenuEvent) : *
      {
         if(param1.currentTarget == this.contextMenuItem1)
         {
            this.goUrl(this.url_snubbyLand);
         }
         else if(param1.currentTarget == this.contextMenuItem2)
         {
            this.goUrl(this.url_music);
         }
         else if(param1.currentTarget == this.contextMenuItem3)
         {
            this.goUrl(this.url_sponsor);
         }
      }
      
      public function hideSpeech() : void
      {
         this.speechMc.alpha = 0;
      }
      
      public function unhideSpeech() : void
      {
         if(this.speechOn || this.delayedSpeechOn)
         {
            this.speechMc.alpha = 100;
         }
      }
      
      public function getGameElements() : void
      {
         this.player = this.g.player;
         this.player2 = this.g.player2;
         this.player3 = this.g.player3;
         this.player4 = this.g.player4;
         this.player.gotoAndStop(this.playerColor);
         this.player2.gotoAndStop(this.playerColor);
         this.player3.gotoAndStop(this.playerColor);
         this.player4.gotoAndStop(this.playerColor);
         this.player.alpha = 1;
         if(this.motionTrailsOn)
         {
            this.player2.alpha = this.shadow1;
            this.player3.alpha = this.shadow2;
            this.player4.alpha = this.shadow3;
         }
         else
         {
            this.player2.alpha = 0;
            this.player3.alpha = 0;
            this.player4.alpha = 0;
         }
         this.enemies = this.g.enemies;
         this.enemies2 = this.g.enemies2;
         this.enemies3 = this.g.enemies3;
         this.enemies4 = this.g.enemies4;
         if(this.motionTrailsOn)
         {
            this.enemies2.alpha = this.shadow1;
            this.enemies3.alpha = this.shadow2;
            this.enemies4.alpha = this.shadow3;
         }
         else
         {
            this.enemies2.alpha = 0;
            this.enemies3.alpha = 0;
            this.enemies4.alpha = 0;
         }
         this.walls = this.g.walls;
         this.bars = this.g.bars;
         this.speechMc = this.g.speech;
         if(this.g.credits)
         {
            this.credits = this.g.credits;
         }
         if(this.g.coins)
         {
            this.coinsMc = this.g.coins;
         }
         if(this.g.keys)
         {
            this.keysMc = this.g.keys;
         }
      }
      
      public function setCurCheck(param1:MovieClip) : void
      {
         this.curCheck = param1;
         this.curCheck_mapRow = this.mapRow;
         this.curCheck_mapCol = this.mapCol;
         this.curCheck.gotoAndStop(1);
         var _loc2_:Number = 0;
         while(_loc2_ < this.maxChecks)
         {
            if(this.g["c" + _loc2_] == this.curCheck)
            {
               this.curCheck_num = _loc2_;
            }
            _loc2_++;
         }
      }
      
      public function hitChecks() : void
      {
         var _loc1_:Number = NaN;
         if(this.moveReady)
         {
            _loc1_ = 0;
            while(_loc1_ < this.maxChecks)
            {
               if(!(this.g["c" + _loc1_] && !this.wonLevel))
               {
                  break;
               }
               if(!this.wonGame && this.mapCol == this.levelFinishes[this.level][4] && this.mapRow == this.levelFinishes[this.level][5] && _loc1_ == this.levelFinishes[this.level][6] && this.player.hitTestObject(this.g["c" + _loc1_]))
               {
                  this.writeEvent("checkpoint",_loc1_);
                  this.justGotItem = false;
                  this.g["c" + _loc1_].gotoAndPlay("blip");
                  this.wonGame = true;
                  this.wonLevel = true;
                  this.writeEvent("wonLevel");
                  this.invincible = true;
                  this.playSfx(this.sfx_win);
               }
               if(!this.wonGame && this.player.hitTestObject(this.g["c" + _loc1_]) && this.justGotItem)
               {
                  this.writeEvent("checkpoint",_loc1_);
                  this.justGotItem = false;
                  this.setCurCheck(this.g["c" + _loc1_]);
                  this.g["c" + _loc1_].gotoAndPlay("blip");
                  this.resetCoinsCollected();
                  this.resetKeysCollected();
                  this.playSfx(this.sfx_check);
                  this.saveGame();
               }
               else if(!this.wonGame && this.mapCol == this.levelFinishes[this.level][0] && this.mapRow == this.levelFinishes[this.level][1] && _loc1_ == this.levelFinishes[this.level][2] && this.player.hitTestObject(this.g["c" + _loc1_]))
               {
                  this.writeEvent("checkpoint",_loc1_);
                  this.justGotItem = false;
                  this.g["c" + _loc1_].gotoAndPlay("blip");
                  this.showSpeech(this.levelFinishes[this.level][3]);
                  this.winLevel(this.level);
                  this.curCheck_mapRow = this.mapRow;
                  this.curCheck_mapCol = this.mapCol;
                  this.curCheck_num = _loc1_;
                  this.saveGame();
               }
               else if(!this.wonGame && this.justDied && this.player.hitTestObject(this.g["c" + _loc1_]))
               {
                  this.writeEvent("checkpoint",_loc1_);
                  this.justGotItem = false;
                  this.justDied = false;
                  this.setCurCheck(this.g["c" + _loc1_]);
                  this.g["c" + _loc1_].gotoAndPlay("blip");
                  this.resetCoinsCollected();
                  this.resetKeysCollected();
                  this.saveGame();
               }
               else if(!this.wonGame && this.justSwitchedMapWithCheck && this.player.hitTestObject(this.g["c" + _loc1_]))
               {
                  this.writeEvent("checkpoint",_loc1_);
                  this.justGotItem = false;
                  this.justSwitchedMapWithCheck = false;
                  this.setCurCheck(this.g["c" + _loc1_]);
                  this.resetCoinsCollected();
                  this.resetKeysCollected();
                  this.saveGame();
               }
               else if(!this.wonGame && this.player.hitTestObject(this.g["c" + _loc1_]) && this.curCheck != this.g["c" + _loc1_])
               {
                  if(this.curCheck_num != _loc1_ || this.curCheck_mapCol != this.mapCol || this.curCheck_mapRow != this.mapRow)
                  {
                     this.writeEvent("checkpoint",_loc1_);
                     this.justGotItem = false;
                     this.setCurCheck(this.g["c" + _loc1_]);
                     this.g["c" + _loc1_].gotoAndPlay("blip");
                     this.resetCoinsCollected();
                     this.resetKeysCollected();
                     this.playSfx(this.sfx_check);
                     this.saveGame();
                  }
               }
               else if(!this.wonGame && this.player.hitTestObject(this.g["c" + _loc1_]) && this.getPlayerLocation() != "middle")
               {
                  this.saveGame();
                  this.switchMap(_loc1_,true);
               }
               else if(!this.wonGame && this.player.hitTestObject(this.g["c" + _loc1_]) && (this.mapRow != this.curCheck_mapRow || this.mapCol != this.curCheck_mapCol))
               {
                  this.writeEvent("checkpoint",_loc1_);
                  this.justGotItem = false;
                  this.setCurCheck(this.g["c" + _loc1_]);
                  this.g["c" + _loc1_].gotoAndPlay("blip");
                  this.resetCoinsCollected();
                  this.resetKeysCollected();
                  this.playSfx(this.sfx_check);
                  this.saveGame();
               }
               _loc1_++;
            }
         }
      }
      
      public function checkForMapSwitch() : void
      {
         if(this.getPlayerLocation() != "middle")
         {
            this.switchMap(0,false);
         }
      }
      
      public function switchMap(param1:Number, param2:Boolean) : void
      {
         var _loc3_:Number = NaN;
         if(!this.wonLevel && this.inMainGame)
         {
            if(param2)
            {
               this.justSwitchedMapWithCheck = true;
               _loc3_ = 0;
               while(_loc3_ < this.mapEntrances.length)
               {
                  if(this.level == this.mapEntrances[_loc3_][0] && this.mapRow == this.mapEntrances[_loc3_][2] && this.mapCol == this.mapEntrances[_loc3_][1] && param1 == this.mapEntrances[_loc3_][3])
                  {
                     break;
                  }
                  _loc3_++;
               }
               this.mapRow = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(this
               .mapEntrances[_loc3_][5]))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
               this.mapCol = this.mapEntrances[_loc3_][4];
               this.enumerateMapCol();
            }
            else if(this.getPlayerLocation() == "top")
            {
               var _loc4_:con_7 = this;
               var _loc5_:Number = _loc4_.mapRow - 1;
               _loc4_.mapRow = _loc5_;
            }
            else if(this.getPlayerLocation() == "bottom")
            {
               _loc4_ = this;
               _loc5_ = _loc4_.mapRow + 1;
               _loc4_.mapRow = _loc5_;
            }
            else if(this.getPlayerLocation() == "left")
            {
               if(this.mapCol == "B")
               {
                  this.mapCol = "A";
               }
               else if(this.mapCol == "C")
               {
                  this.mapCol = "B";
               }
               else if(this.mapCol == "D")
               {
                  this.mapCol = "C";
               }
               else if(this.mapCol == "E")
               {
                  this.mapCol = "D";
               }
               else if(this.mapCol == "F")
               {
                  this.mapCol = "E";
               }
               else if(this.mapCol == "G")
               {
                  this.mapCol = "F";
               }
               else if(this.mapCol == "H")
               {
                  this.mapCol = "G";
               }
               else if(this.mapCol == "I")
               {
                  this.mapCol = "H";
               }
               else if(this.mapCol == "J")
               {
                  this.mapCol = "I";
               }
               else if(this.mapCol == "K")
               {
                  this.mapCol = "J";
               }
               else if(this.mapCol == "L")
               {
                  this.mapCol = "K";
               }
               else if(this.mapCol == "M")
               {
                  this.mapCol = "L";
               }
               else if(this.mapCol == "N")
               {
                  this.mapCol = "M";
               }
               else if(this.mapCol == "O")
               {
                  this.mapCol = "N";
               }
               else if(this.mapCol == "P")
               {
                  this.mapCol = "O";
               }
               this.enumerateMapCol();
            }
            else if(this.getPlayerLocation() == "right")
            {
               if(this.mapCol == "A")
               {
                  this.mapCol = "B";
               }
               else if(this.mapCol == "B")
               {
                  this.mapCol = "C";
               }
               else if(this.mapCol == "C")
               {
                  this.mapCol = "D";
               }
               else if(this.mapCol == "D")
               {
                  this.mapCol = "E";
               }
               else if(this.mapCol == "E")
               {
                  this.mapCol = "F";
               }
               else if(this.mapCol == "F")
               {
                  this.mapCol = "G";
               }
               else if(this.mapCol == "G")
               {
                  this.mapCol = "H";
               }
               else if(this.mapCol == "H")
               {
                  this.mapCol = "I";
               }
               else if(this.mapCol == "I")
               {
                  this.mapCol = "J";
               }
               else if(this.mapCol == "J")
               {
                  this.mapCol = "K";
               }
               else if(this.mapCol == "K")
               {
                  this.mapCol = "L";
               }
               else if(this.mapCol == "L")
               {
                  this.mapCol = "M";
               }
               else if(this.mapCol == "M")
               {
                  this.mapCol = "N";
               }
               else if(this.mapCol == "N")
               {
                  this.mapCol = "O";
               }
               else if(this.mapCol == "O")
               {
                  this.mapCol = "P";
               }
               this.enumerateMapCol();
            }
            this.addMapDiscovered(this.mapCol,this.mapRow);
            this.g.gotoAndStop("l" + this.level + "_" + this.mapCol + this.mapRow);
            this.getGameElements();
            this.goToNextScene("switchMap");
            if(param2)
            {
               this.setCurCheck(this.g["c" + this.mapEntrances[_loc3_][6]]);
               _loc3_ = 0;
               while(_loc3_ < this.maxChecks)
               {
                  if(this.g["c" + _loc3_] && this.g["c" + _loc3_].currentFrame > 1)
                  {
                     this.g["c" + _loc3_].gotoAndStop(1);
                  }
                  _loc3_++;
               }
            }
            this.updateBars();
            this.initEnemies();
            this.initEnemiesStop();
            this.placePlayerMapSwitch();
            this.initCoins();
            this.initKeys();
            this.initPaint();
            this.getWallTiles();
            this.showSpeech(this.getMapSpeech());
         }
      }
      
      public function switchMap_die() : *
      {
         this.justDied = true;
         this.mapRow = this.curCheck_mapRow;
         this.mapCol = this.curCheck_mapCol;
         this.enumerateMapCol();
         this.g.gotoAndStop("l" + this.level + "_" + this.mapCol + this.mapRow);
         this.getGameElements();
         this.updateBars();
         this.initEnemies();
         this.initEnemiesStop();
         this.hideSpeech();
         this.showDeathsSpeech();
         this.playerAtCheck(true);
         this.initCoins();
         this.initKeys();
         this.initPaint();
         this.getWallTiles();
      }
      
      public function getPlayerLocation() : String
      {
         var _loc1_:String = "middle";
         if(this.player.x < this.mapLeft)
         {
            _loc1_ = "left";
         }
         else if(this.player.x > this.mapRight)
         {
            _loc1_ = "right";
         }
         else if(this.player.y < this.mapTop)
         {
            _loc1_ = "top";
         }
         else if(this.player.y > this.mapBottom)
         {
            _loc1_ = "bottom";
         }
         return _loc1_;
      }
      
      public function placePlayerMapSwitch() : void
      {
         if(this.getPlayerLocation() == "top")
         {
            this.player.y = this.mapBottom;
            this.speechMc.y = this.mapBottom;
         }
         else if(this.getPlayerLocation() == "bottom")
         {
            this.player.y = this.mapTop;
            this.speechMc.y = this.mapTop;
         }
         else if(this.getPlayerLocation() == "left")
         {
            this.player.x = this.mapRight;
            this.speechMc.x = this.mapRight;
         }
         else if(this.getPlayerLocation() == "right")
         {
            this.player.x = this.mapLeft;
            this.speechMc.x = this.mapLeft;
         }
      }
      
      public function showSpeech(param1:Number) : void
      {
         if(param1 != 0 && this.speechBubblesOn)
         {
            if(!this.doorOpenCutOn && !this.doorOpenCutOn_gold)
            {
               if(this.speechOn || this.delayedSpeechOn)
               {
                  this.curSpeech = param1;
                  this.speech = param1;
                  this.delayedSpeechOn = false;
                  this.delayedSpeechTimer = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(0))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
                  this.speechTimer = this.speechTimer_total;
                  this.speechMc.speechBubble.gotoAndStop(param1);
                  this.speechMc.speechBubbleShadow.gotoAndStop(param1);
                  this.speechMc.alpha = this.speechAlpha;
                  this.flipSpeech_reset();
                  this.flipSpeech();
                  this.playSfx(this.sfx_speech);
                  if(this.isMapSpeech)
                  {
                     this.mapSpeeches[this.mapSpeechElement][4] = true;
                     this.isMapSpeech = false;
                  }
               }
               else
               {
                  this.curSpeech = param1;
                  this.speech = param1;
                  this.delayedSpeechOn = true;
                  this.delayedSpeechTimer = this.delayedSpeechTimer_total;
                  this.speechMc.speechBubble.gotoAndStop(param1);
                  this.speechMc.speechBubbleShadow.gotoAndStop(param1);
                  this.flipSpeech_reset();
                  this.flipSpeech();
                  if(this.isMapSpeech)
                  {
                     this.mapSpeeches[this.mapSpeechElement][4] = true;
                     this.isMapSpeech = false;
                  }
               }
            }
         }
         else if(!this.speechBubblesOn)
         {
            if(this.isMapSpeech)
            {
               this.mapSpeeches[this.mapSpeechElement][4] = true;
               this.isMapSpeech = false;
            }
         }
      }
      
      public function getMapSpeech() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:Boolean = false;
         if(this.level == 0)
         {
            return this.mapSpeeches[0][3];
         }
         if(this.level == 6)
         {
            return this.mapSpeeches[10][3];
         }
         _loc1_ = 1;
         while(_loc1_ < this.mapSpeeches.length)
         {
            if(this.level == this.mapSpeeches[_loc1_][0] && this.mapCol == this.mapSpeeches[_loc1_][1] && this.mapRow == this.mapSpeeches[_loc1_][2] && !this.mapSpeeches[_loc1_][4])
            {
               _loc2_ = true;
               break;
            }
            _loc1_++;
         }
         if(_loc2_)
         {
            this.isMapSpeech = true;
            this.mapSpeechElement = _loc1_;
            return this.mapSpeeches[_loc1_][3];
         }
         this.isMapSpeech = false;
         return 0;
      }
      
      public function initCoins() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         if(this.level > 0 && this.inMainGame && this.coinsMc)
         {
            _loc1_ = 0;
            if(this.motionTrailsOn)
            {
               if(this.walls.gd)
               {
                  this.walls.gd.d1.gotoAndStop(1);
                  this.walls.gd.d2.gotoAndStop(1);
                  this.walls.gd.d3.gotoAndStop(1);
               }
            }
            else if(this.walls.gd)
            {
               this.walls.gd.d1.gotoAndStop(2);
               this.walls.gd.d2.gotoAndStop(2);
               this.walls.gd.d3.gotoAndStop(2);
            }
            if(!this.doorOpenCutOn && !this.doorOpenCutOn_gold)
            {
               _loc1_ = 0;
               while(_loc1_ < this.mapCoins[this.level][this.mapCol_num][this.mapRow].length)
               {
                  if(this.justFinishedGoldCut)
                  {
                     this.coinsMc["c" + _loc1_].alpha = 0;
                  }
                  else
                  {
                     if(this.mapCoins[this.level][this.mapCol_num][this.mapRow][_loc1_])
                     {
                        _loc2_ = 0;
                        while(_loc2_ < this.maxChecks)
                        {
                           if(this.g["c" + _loc2_] && this.coinsMc["c" + _loc1_])
                           {
                              if(this.player.hitTestObject(this.g["c" + _loc2_]) && this.coinsMc["c" + _loc1_].hitTestObject(this.g["c" + _loc2_]) && this.coinsMc["c" + _loc1_].alpha > 0)
                              {
                                 this.writeEvent("coin",_loc2_);
                                 this.coinsMc["c" + _loc1_].alpha = 1 - this.itemFade;
                                 if(this.coins == this.levelCoins[this.level])
                                 {
                                    if(this.mapCol == this.levelFinishes[this.level][0] && this.mapRow == this.levelFinishes[this.level][1])
                                    {
                                       this.walls.gd.gotoAndStop("open");
                                       this.getWallTiles();
                                       this.walls.gd.gotoAndPlay(2);
                                       this.playSfx(this.sfx_door);
                                    }
                                    else
                                    {
                                       this.playSfx(this.sfx_coin);
                                       this.startDoorOpenCut(0,true);
                                    }
                                 }
                                 else
                                 {
                                    this.playSfx(this.sfx_coin);
                                 }
                              }
                           }
                           _loc2_++;
                        }
                        if(this.coinsMc["c" + _loc1_].alpha == 1)
                        {
                           this.coinsMc["c" + _loc1_].alpha = 0;
                        }
                     }
                     if(this.coinsMc["c" + _loc1_].currentFrame == 1)
                     {
                        this.coinsMc["c" + _loc1_].gotoAndPlay(Math.floor(Math.random() * this.coinsMc["c" + _loc1_].totalFrames + 1));
                     }
                  }
                  _loc1_++;
               }
               if(this.walls.gd && this.walls.gd.currentFrame > 1 && this.coins < this.levelCoins[this.level] && this.walls.gd.currentFrame != this.doorOpenFrame + 1)
               {
                  this.getWallTiles(this.walls.gd);
                  this.walls.gd.gotoAndPlay("close");
                  this.playSfx(this.sfx_door);
               }
            }
            else if(this.doorOpenCutOn)
            {
               _loc1_ = 0;
               while(_loc1_ < this.mapCoins[this.level][this.enumerateMapCol_any(this.mapKeys[this.level][this.doorOpenCutKey][2])][this.mapKeys[this.level][this.doorOpenCutKey][3]].length)
               {
                  if(this.mapCoins[this.level][this.enumerateMapCol_any(this.mapKeys[this.level][this.doorOpenCutKey][2])][this.mapKeys[this.level][this.doorOpenCutKey][3]][_loc1_])
                  {
                     this.coinsMc["c" + _loc1_].alpha = 0;
                  }
                  else if(this.coinsMc["c" + _loc1_].currentFrame == 1)
                  {
                     this.coinsMc["c" + _loc1_].gotoAndPlay(Math.floor(Math.random() * this.coinsMc["c" + _loc1_].totalFrames + 1));
                  }
                  _loc1_++;
               }
            }
            else if(this.doorOpenCutOn_gold)
            {
               _loc1_ = 0;
               while(_loc1_ < this.mapCoins[this.level][this.enumerateMapCol_any(this.levelFinishes[this.level][0])][this.levelFinishes[this.level][1]].length)
               {
                  if(this.mapCoins[this.level][this.enumerateMapCol_any(this.levelFinishes[this.level][0])][this.levelFinishes[this.level][1]][_loc1_])
                  {
                     this.coinsMc["c" + _loc1_].alpha = 0;
                  }
                  else if(this.coinsMc["c" + _loc1_].currentFrame == 1)
                  {
                     this.coinsMc["c" + _loc1_].gotoAndPlay(Math.floor(Math.random() * this.coinsMc["c" + _loc1_].totalFrames + 1));
                  }
                  _loc1_++;
               }
            }
            this.justFinishedGoldCut = false;
         }
      }
      
      public function initKeys() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         if(this.level > 0 && this.inMainGame && this.keysMc)
         {
            _loc1_ = 0;
            _loc2_ = 0;
            if(this.motionTrailsOn)
            {
               _loc1_ = 0;
               while(_loc1_ < this.mapKeys[this.level].length)
               {
                  if(this.walls["d" + _loc1_])
                  {
                     this.walls["d" + _loc1_].d1.gotoAndStop(1);
                     this.walls["d" + _loc1_].d2.gotoAndStop(1);
                     this.walls["d" + _loc1_].d3.gotoAndStop(1);
                  }
                  _loc1_++;
               }
            }
            else
            {
               _loc1_ = 0;
               while(_loc1_ < this.mapKeys[this.level].length)
               {
                  if(this.walls["d" + _loc1_])
                  {
                     this.walls["d" + _loc1_].d1.gotoAndStop(2);
                     this.walls["d" + _loc1_].d2.gotoAndStop(2);
                     this.walls["d" + _loc1_].d3.gotoAndStop(2);
                  }
                  _loc1_++;
               }
            }
            if(!this.doorOpenCutOn && !this.doorOpenCutOn_gold)
            {
               if(this.coins == this.levelCoins[this.level] && this.mapCol == this.levelFinishes[this.level][0] && this.mapRow == this.levelFinishes[this.level][1])
               {
                  this.walls.gd.gotoAndStop("open");
               }
               _loc1_ = 0;
               while(_loc1_ < this.mapKeys[this.level].length)
               {
                  if(this.mapKeys[this.level][_loc1_][0] == this.mapCol && this.mapKeys[this.level][_loc1_][1] == this.mapRow && this.mapKeys[this.level][_loc1_][4])
                  {
                     if(this.keysMc["k" + _loc1_].alpha == 1)
                     {
                        this.keysMc["k" + _loc1_].alpha = 0;
                        if(this.mapKeys[this.level][_loc1_][2] == this.mapCol && this.mapKeys[this.level][_loc1_][3] == this.mapRow)
                        {
                           this.walls["d" + _loc1_].gotoAndStop("open");
                        }
                     }
                  }
                  if((this.mapKeys[this.level][_loc1_][0] != this.mapCol || this.mapKeys[this.level][_loc1_][1] != this.mapRow) && this.mapKeys[this.level][_loc1_][2] == this.mapCol && this.mapKeys[this.level][_loc1_][3] == this.mapRow && this.mapKeys[this.level][_loc1_][4])
                  {
                     this.walls["d" + _loc1_].gotoAndStop("open");
                  }
                  _loc2_ = 0;
                  while(_loc2_ < this.maxChecks)
                  {
                     if(this.g["c" + _loc2_] && this.keysMc["k" + _loc1_])
                     {
                        if(this.player.hitTestObject(this.g["c" + _loc2_]) && this.keysMc["k" + _loc1_].hitTestObject(this.g["c" + _loc2_]))
                        {
                           if(this.keysMc["k" + _loc1_].alpha == 0)
                           {
                              this.writeEvent("key",_loc1_);
                              this.mapKeys[this.level][_loc1_][4] = true;
                              this.keysMc["k" + _loc1_].alpha = 0;
                              if(this.walls["d" + _loc1_])
                              {
                                 this.walls["d" + _loc1_].gotoAndStop("open");
                              }
                           }
                        }
                     }
                     _loc2_++;
                  }
                  if(this.mapKeys[this.level][_loc1_][0] == this.mapCol && this.mapKeys[this.level][_loc1_][1] == this.mapRow && !this.mapKeys[this.level][_loc1_][4])
                  {
                     if(this.keysMc["k" + _loc1_].currentFrame == 1)
                     {
                        this.keysMc["k" + _loc1_].gotoAndPlay(Math.floor(Math.random() * this.keysMc["k" + _loc1_].totalFrames + 1));
                     }
                     if(this.mapKeys[this.level][_loc1_][2] == this.mapCol && this.mapKeys[this.level][_loc1_][3] == this.mapRow)
                     {
                        if(this.keysMc["k" + _loc1_].alpha < 1 && this.walls["d" + _loc1_].currentFrame != this.doorOpenFrame + 1)
                        {
                           this.getWallTiles(this.walls["d" + _loc1_]);
                           this.walls["d" + _loc1_].gotoAndPlay("close");
                           _loc2_ = 0;
                           while(_loc2_ < this.maxChecks)
                           {
                              if(this.g["c" + _loc2_])
                              {
                                 if(!this.player.hitTestObject(this.g["c" + _loc2_]) && this.keysMc["k" + _loc1_].alpha != 0)
                                 {
                                    this.playSfx(this.sfx_door);
                                 }
                              }
                              _loc2_++;
                           }
                        }
                     }
                  }
                  _loc1_++;
               }
            }
            else if(this.doorOpenCutOn && this.player.alpha == 0)
            {
               if(this.coins == this.levelCoins[this.level] && this.walls.gd)
               {
                  this.walls.gd.gotoAndStop("open");
               }
               _loc1_ = 0;
               while(_loc1_ < this.mapKeys[this.level].length)
               {
                  if(this.mapKeys[this.level][_loc1_][0] == this.mapKeys[this.level][this.doorOpenCutKey][2] && this.mapKeys[this.level][_loc1_][1] == this.mapKeys[this.level][this.doorOpenCutKey][3] && this.mapKeys[this.level][_loc1_][4])
                  {
                     this.keysMc["k" + _loc1_].alpha = 0;
                     if(this.mapKeys[this.level][_loc1_][2] == this.mapKeys[this.level][this.doorOpenCutKey][2] && this.mapKeys[this.level][_loc1_][3] == this.mapKeys[this.level][this.doorOpenCutKey][3])
                     {
                        this.walls["d" + _loc1_].gotoAndStop("open");
                     }
                  }
                  if(this.mapKeys[this.level][_loc1_][2] == this.mapKeys[this.level][this.doorOpenCutKey][2] && this.mapKeys[this.level][_loc1_][3] == this.mapKeys[this.level][this.doorOpenCutKey][3] && this.mapKeys[this.level][_loc1_][4])
                  {
                     this.walls["d" + _loc1_].gotoAndStop("open");
                  }
                  if(this.mapKeys[this.level][_loc1_][0] == this.mapKeys[this.level][this.doorOpenCutKey][2] && this.mapKeys[this.level][_loc1_][1] == this.mapKeys[this.level][this.doorOpenCutKey][3] && !this.mapKeys[this.level][_loc1_][4])
                  {
                     if(this.keysMc["k" + _loc1_].currentFrame == 1)
                     {
                        this.keysMc["k" + _loc1_].gotoAndPlay(Math.floor(Math.random() * this.keysMc["k" + _loc1_].totalFrames + 1));
                     }
                     if(this.mapKeys[this.level][_loc1_][2] == this.mapKeys[this.level][this.doorOpenCutKey][2] && this.mapKeys[this.level][_loc1_][3] == this.mapKeys[this.level][this.doorOpenCutKey][3])
                     {
                        this.walls["d" + _loc1_].gotoAndStop(1);
                     }
                  }
                  _loc1_++;
               }
            }
            else if(this.doorOpenCutOn_gold)
            {
               _loc1_ = 0;
               while(_loc1_ < this.mapKeys[this.level].length)
               {
                  if(this.mapKeys[this.level][_loc1_][0] == this.levelFinishes[this.level][0] && this.mapKeys[this.level][_loc1_][1] == this.levelFinishes[this.level][1] && this.mapKeys[this.level][_loc1_][4])
                  {
                     this.keysMc["k" + _loc1_].alpha = 0;
                  }
                  if(this.mapKeys[this.level][_loc1_][2] == this.levelFinishes[this.level][0] && this.mapKeys[this.level][_loc1_][3] == this.levelFinishes[this.level][1] && this.mapKeys[this.level][_loc1_][4])
                  {
                     this.walls["d" + _loc1_].gotoAndStop("open");
                  }
                  _loc1_++;
               }
            }
         }
      }
      
      public function initPaint() : void
      {
         if(this.level > 0 && this.inMainGame && this.mapPaint[this.level][2] && this.g.paint)
         {
            this.g.paint.alpha = 0;
         }
      }
      
      public function getCoins() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Boolean = false;
         var _loc3_:Number = NaN;
         this.updateBars();
         if(this.level > 0 && this.inMainGame && this.coinsMc && (this.player.alpha == 1 || this.playerFadingIn))
         {
            if(!(this.coins == this.levelCoins[this.level] - 1 && (this.doorOpenCutOn || this.doorOpenCutOn_gold)))
            {
               _loc1_ = 0;
               _loc1_ = 0;
               while(_loc1_ < this.mapCoins[this.level][this.mapCol_num][this.mapRow].length)
               {
                  if(this.coinsMc["c" + _loc1_].hit.hitTestObject(this.player) && !this.mapCoins[this.level][this.mapCol_num][this.mapRow][_loc1_])
                  {
                     this.writeEvent("coin",_loc1_);
                     this.mapCoins[this.level][this.mapCol_num][this.mapRow][_loc1_] = true;
                     this.mapCoins_temp[this.level][this.mapCol_num][this.mapRow][_loc1_] = true;
                     this.coinsMc["c" + _loc1_].alpha -= this.itemFade;
                     var _loc4_:con_7 = this;
                     var _loc5_:Number = _loc4_.coins + 1;
                     _loc4_.coins = _loc5_;
                     _loc2_ = false;
                     _loc3_ = 0;
                     while(_loc3_ < this.maxChecks)
                     {
                        if(this.g["c" + _loc3_])
                        {
                           if(this.player.hitTestObject(this.g["c" + _loc3_]))
                           {
                              _loc2_ = true;
                              this.mapCoins_temp[this.level][this.mapCol_num][this.mapRow][_loc1_] = false;
                           }
                        }
                        _loc3_++;
                     }
                     if(!_loc2_)
                     {
                        this.justGotItem = true;
                     }
                     if(this.coins == this.levelCoins[this.level])
                     {
                        if(this.mapCol == this.levelFinishes[this.level][0] && this.mapRow == this.levelFinishes[this.level][1])
                        {
                           this.walls.gd.gotoAndStop("open");
                           this.getWallTiles();
                           this.walls.gd.gotoAndPlay(2);
                           this.playSfx(this.sfx_door);
                        }
                        else
                        {
                           this.playSfx(this.sfx_coin);
                           this.startDoorOpenCut(0,true);
                        }
                     }
                     else
                     {
                        this.playSfx(this.sfx_coin);
                     }
                     if(_loc2_)
                     {
                        this.saveGame();
                     }
                  }
                  _loc1_++;
               }
            }
         }
      }
      
      public function getKeys() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Boolean = false;
         var _loc3_:Number = NaN;
         if(this.level > 0 && this.inMainGame && this.keysMc)
         {
            _loc1_ = 0;
            _loc1_ = 0;
            while(_loc1_ < this.mapKeys[this.level].length)
            {
               if(this.mapKeys[this.level][_loc1_][0] == this.mapCol && this.mapKeys[this.level][_loc1_][1] == this.mapRow)
               {
                  if(this.keysMc["k" + _loc1_].hit.hitTestObject(this.player) && !this.mapKeys[this.level][_loc1_][4])
                  {
                     this.writeEvent("key",_loc1_);
                     this.keysMc["k" + _loc1_].alpha -= this.itemFade;
                     _loc2_ = false;
                     _loc3_ = 0;
                     while(_loc3_ < this.maxChecks)
                     {
                        if(this.g["c" + _loc3_])
                        {
                           if(this.player.hitTestObject(this.g["c" + _loc3_]))
                           {
                              _loc2_ = true;
                           }
                        }
                        _loc3_++;
                     }
                     if(!_loc2_)
                     {
                        this.justGotItem = true;
                     }
                     if(this.mapKeys[this.level][_loc1_][2] == this.mapCol && this.mapKeys[this.level][_loc1_][3] == this.mapRow)
                     {
                        this.mapKeys[this.level][_loc1_][4] = true;
                        this.mapKeys_temp[this.level][_loc1_][4] = true;
                        this.walls["d" + _loc1_].gotoAndStop("open");
                        this.getWallTiles();
                        this.walls["d" + _loc1_].gotoAndPlay(2);
                        this.playSfx(this.sfx_door);
                     }
                     else
                     {
                        this.playSfx(this.sfx_key);
                        this.startDoorOpenCut(_loc1_,false);
                     }
                     if(_loc2_)
                     {
                        this.saveGame();
                     }
                  }
               }
               _loc1_++;
            }
         }
      }
      
      public function getPaint() : void
      {
         if(this.level > 0 && this.level < 6 && this.inMainGame && !this.mapPaint[this.level][2] && this.mapCol == this.mapPaint[this.level][0] && this.mapRow == this.mapPaint[this.level][1])
         {
            if(this.g.paint.hitTestObject(this.player) && this.g.paint.alpha == 1)
            {
               this.writeEvent("paint");
               this.mapPaint[this.level][2] = true;
               this.g.paint.alpha -= this.itemFade;
               this.playerColor = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(this
               .mapPaint[this.level][3]))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
               this.showSpeech(this.mapPaint[this.level][4]);
               this.playSfx(this.sfx_paint);
               this.updatePlayerColor();
               this.saveGame();
            }
         }
      }
      
      public function updatePlayerColor() : *
      {
         this.player.gotoAndStop(this.playerColor);
         this.player2.gotoAndStop(this.playerColor);
         this.player3.gotoAndStop(this.playerColor);
         this.player4.gotoAndStop(this.playerColor);
      }
      
      public function resetCoins() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Boolean = false;
         if(this.level > 0 && this.inMainGame)
         {
            _loc1_ = 0;
            while(_loc1_ < this.mapCoins_temp.length)
            {
               _loc2_ = 0;
               while(_loc2_ < this.mapCoins_temp[_loc1_].length)
               {
                  _loc3_ = 0;
                  while(_loc3_ < this.mapCoins_temp[_loc1_][_loc2_].length)
                  {
                     _loc4_ = 0;
                     while(_loc4_ < this.mapCoins_temp[_loc1_][_loc2_][_loc3_].length)
                     {
                        if(this.mapCoins_temp[_loc1_][_loc2_][_loc3_][_loc4_])
                        {
                           _loc6_ = false;
                           _loc5_ = 0;
                           while(_loc5_ < this.maxChecks)
                           {
                              if(this.coinsMc["c" + _loc4_])
                              {
                                 if(this.g["c" + _loc5_])
                                 {
                                    if(this.g["c" + _loc5_].hitTestObject(this.coinsMc["c" + _loc4_]))
                                    {
                                       _loc6_ = true;
                                       this.coinsMc["c" + _loc4_].alpha = 0;
                                       if(this.mapCoins_temp[_loc1_][_loc2_][_loc3_][_loc4_])
                                       {
                                          this.mapCoins[_loc1_][_loc2_][_loc3_][_loc4_] = true;
                                       }
                                       this.mapCoins_temp[_loc1_][_loc2_][_loc3_][_loc4_] = false;
                                    }
                                 }
                              }
                              _loc5_++;
                           }
                           if(!_loc6_)
                           {
                              this.mapCoins[_loc1_][_loc2_][_loc3_][_loc4_] = false;
                              var _loc7_:con_7 = this;
                              var _loc8_:Number = _loc7_.coins - 1;
                              _loc7_.coins = _loc8_;
                           }
                        }
                        _loc4_++;
                     }
                     _loc3_++;
                  }
                  _loc2_++;
               }
               _loc1_++;
            }
         }
         this.updateBars();
         this.initCoins();
         this.resetCoinsCollected();
      }
      
      public function resetKeys() : Array
      {
         var _loc1_:Number = NaN;
         var keys:Array = [];
         if(this.level > 0 && this.inMainGame)
         {
            _loc1_ = 0;
            while(_loc1_ < this.mapKeys[this.level].length)
            {
               if(this.mapKeys_temp[this.level][_loc1_][4])
               {
                  this.mapKeys[this.level][_loc1_][4] = false;
                  this.mapKeys_temp[this.level][_loc1_][4] = false;
                  keys.push(_loc1_);
               }
               _loc1_++;
            }
         }
         this.initKeys();
         this.resetKeysCollected();
         return keys;
      }
      
      public function resetCoinsCollected() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         if(this.level > 0 && this.inMainGame)
         {
            _loc1_ = 0;
            while(_loc1_ < this.mapCoins_temp.length)
            {
               _loc2_ = 0;
               while(_loc2_ < this.mapCoins_temp[_loc1_].length)
               {
                  _loc3_ = 0;
                  while(_loc3_ < this.mapCoins_temp[_loc1_][_loc2_].length)
                  {
                     _loc4_ = 0;
                     while(_loc4_ < this.mapCoins_temp[_loc1_][_loc2_][_loc3_].length)
                     {
                        this.mapCoins_temp[_loc1_][_loc2_][_loc3_][_loc4_] = false;
                        _loc4_++;
                     }
                     _loc3_++;
                  }
                  _loc2_++;
               }
               _loc1_++;
            }
         }
      }
      
      public function resetKeysCollected() : void
      {
         var _loc1_:Number = NaN;
         if(this.level > 0 && this.inMainGame)
         {
            _loc1_ = 0;
            while(_loc1_ < this.mapKeys_temp[this.level].length)
            {
               this.mapKeys_temp[this.level][_loc1_][4] = false;
               _loc1_++;
            }
         }
      }
      
      public function fadeItems() : void
      {
         var _loc1_:Number = NaN;
         if(this.level > 0 && this.level < 6 && this.inMainGame)
         {
            _loc1_ = 0;
            if(this.coinsMc)
            {
               _loc1_ = 0;
               while(_loc1_ < this.mapCoins[this.level][this.mapCol_num][this.mapRow].length)
               {
                  if((this.mapCoins[this.level][this.mapCol_num][this.mapRow][_loc1_] == true || (this.doorOpenCutOn || this.doorOpenCutOn_gold)) && this.coinsMc["c" + _loc1_] && this.coinsMc["c" + _loc1_].alpha > 0 && this.coinsMc["c" + _loc1_].alpha < 1)
                  {
                     this.coinsMc["c" + _loc1_].alpha -= this.itemFade;
                     if(this.coinsMc["c" + _loc1_].alpha < 0)
                     {
                        this.coinsMc["c" + _loc1_].alpha = 0;
                     }
                  }
                  else if(this.mapCoins[this.level][this.mapCol_num][this.mapRow][_loc1_] == false && !this.doorOpenCutOn && !this.doorOpenCutOn_gold && this.coinsMc["c" + _loc1_] && this.coinsMc["c" + _loc1_].alpha < 1)
                  {
                     this.coinsMc["c" + _loc1_].alpha += this.itemFade;
                     if(this.coinsMc["c" + _loc1_].alpha > 1)
                     {
                        this.coinsMc["c" + _loc1_].alpha = 1;
                     }
                  }
                  _loc1_++;
               }
            }
            if(this.keysMc)
            {
               _loc1_ = 0;
               while(_loc1_ < this.mapKeys[this.level].length)
               {
                  if((this.mapKeys[this.level][_loc1_][4] || (this.doorOpenCutOn || this.doorOpenCutOn_gold)) && this.keysMc["k" + _loc1_] && this.keysMc["k" + _loc1_].alpha > 0 && this.keysMc["k" + _loc1_].alpha < 1)
                  {
                     this.keysMc["k" + _loc1_].alpha -= this.itemFade;
                     if(this.keysMc["k" + _loc1_].alpha < 0)
                     {
                        this.keysMc["k" + _loc1_].alpha = 0;
                     }
                  }
                  else if(!this.mapKeys[this.level][_loc1_][4] && !this.doorOpenCutOn && !this.doorOpenCutOn_gold && this.keysMc["k" + _loc1_] && this.keysMc["k" + _loc1_].alpha < 1)
                  {
                     this.keysMc["k" + _loc1_].alpha += this.itemFade;
                     if(this.keysMc["k" + _loc1_].alpha > 1)
                     {
                        this.keysMc["k" + _loc1_].alpha = 1;
                     }
                  }
                  _loc1_++;
               }
            }
            if(this.g.paint && this.mapPaint[this.level][2] && this.g.paint.alpha > 0 && this.g.paint.alpha < 1)
            {
               this.g.paint.alpha -= this.itemFade;
            }
         }
      }
      
      public function playerFadeOut() : void
      {
         if(!this.moveReady && this.player.alpha > 0 && this.player.alpha < 1 && !this.doorOpenCutOn && !this.doorOpenCutOn_gold)
         {
            this.player.alpha -= this.dieFadeSpeed;
         }
      }
      
      public function respawnPlayer() : void
      {
         if(!this.moveReady && this.player.alpha <= 0 && !this.doorOpenCutOn && !this.doorOpenCutOn_gold)
         {
            var _loc1_:con_7 = this;
            var _loc2_:Number = _loc1_.deaths + 1;
            _loc1_.deaths = _loc2_;
            this.writeEvent("respawn");
            if(this.speechTimer < this.speechTimer_showAfterDie)
            {
               this.speechMc.alpha = 0;
            }
            if(this.level > 0 && (this.mapRow != this.curCheck_mapRow || this.mapCol != this.curCheck_mapCol))
            {
               this.switchMap_die();
            }
            else
            {
               this.playerAtCheck(true);
               this.showDeathsSpeech();
               this.updateBars();
               this.initCoins();
               this.initKeys();
               this.initPaint();
            }
         }
      }
      
      public function willSwitchMapDie() : Boolean
      {
         return !this.moveReady && this.player.alpha <= 0 && !this.doorOpenCutOn && !this.doorOpenCutOn_gold && this.level > 0 && (this.mapRow != this.curCheck_mapRow || this.mapCol != this.curCheck_mapCol);
      }
      
      public function simulateRespawn() : void
      {
         var keys:Array = [];
         var i:Number = 0;
         keys = this.resetKeys();
         while(i < keys.length)
         {
            if(this.walls["d" + keys[i]])
            {
               this.walls["d" + keys[i]].gotoAndStop(41);
            }
            i++;
         }
         var _loc3_:con_7 = this;
         var _loc4_:Number = _loc3_.deaths + 1;
         _loc3_.deaths = _loc4_;
         this.moveReady = true;
         this.justGotItem = false;
         this.playerFadingIn = true;
         this.player.alpha = this.playerResetFade1 / this.playerResetFade2;
         if(this.motionTrailsOn)
         {
            this.player2.alpha = this.shadow1 * this.playerResetFade1 / this.playerResetFade2;
            this.player3.alpha = this.shadow2 * this.playerResetFade1 / this.playerResetFade2;
            this.player4.alpha = this.shadow3 * this.playerResetFade1 / this.playerResetFade2;
         }
         this.resetCoins();
      }
      
      public function simulateCheckpoint() : void
      {
         this.justGotItem = false;
         this.justSwitchedMapWithCheck = false;
         this.justDied = false;
         this.resetCoinsCollected();
         this.resetKeysCollected();
         this.comment = "also set wonLevel/wonGame to true if applicable";
      }
      
      public function hitCheckpointButtons() : void
      {
         if(this.level == 6 && this.inMainGame)
         {
            if(this.g.cMenu && this.player.hitTestObject(this.g.cMenu) && !this.wonLevel)
            {
               this.goBackToMenu();
            }
            else if(this.g.cSubmit && this.player.hitTestObject(this.g.cSubmit) && !this.wonLevel)
            {
               this.nameToSend = this.g.nameText.text;
               this.scoreToSend = this.deaths;
               this.goBackToMenu();
            }
         }
         else if(this.level == 0)
         {
            if(this.player.hitTestObject(this.g.cNewGame) && !this.wonLevel)
            {
               this.g.cNewGame.gotoAndPlay("blip");
               this.showSpeech(this.mapSpeeches[0][4]);
               this.winLevel(this.level);
               this.curCheck_num = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(1))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
            }
            else if(this.player.hitTestObject(this.g.cContinue) && !this.wonLevel && false)
            {
               this.g.cContinue.gotoAndPlay("blip");
               this.showSpeech(this.mapSpeeches[0][5]);
               this.justLoaded = true;
               this.winLevel(this.level);
               this.curCheck_num = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(2))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
            }
            else if(this.player.hitTestObject(this.g.cHighscores) && this.g.cHighscores.currentFrame == 1)
            {
               this.g.cHighscores.gotoAndPlay("blip");
               this.goUrl(this.url_highscores);
               this.playerAtCheck(true);
               this.playSfx(this.sfx_win);
            }
            else if(this.player.hitTestObject(this.g.cSnubbyLand) && this.g.cSnubbyLand.currentFrame == 1)
            {
               this.g.cSnubbyLand.gotoAndPlay("blip");
               this.goUrl(this.url_snubbyLand);
               this.playerAtCheck(true);
               this.playSfx(this.sfx_win);
            }
            else if(this.player.hitTestObject(this.g.cPlayMoreGames) && this.g.cPlayMoreGames.currentFrame == 1)
            {
               this.g.cPlayMoreGames.gotoAndPlay("blip");
               this.goUrl(this.url_sponsor);
               this.playerAtCheck(true);
               this.playSfx(this.sfx_win);
            }
            if(!this.gamePaused)
            {
               this.progressCreditsAnimation();
            }
         }
      }
      
      public function progressCreditsAnimation() : void
      {
         if(this.creditsTimer > 0)
         {
            var _loc1_:con_7 = this;
            var _loc2_:Number = _loc1_.creditsTimer - 1;
            _loc1_.creditsTimer = _loc2_;
         }
         else if(!this.creditsFadeIn && !this.creditsFadeOut)
         {
            this.creditsFadeOut = true;
         }
         if(this.creditsFadeOut)
         {
            if(this.credits.alpha > 0)
            {
               this.credits.alpha -= this.creditsFade;
            }
            else
            {
               this.creditsFadeOut = false;
               this.creditsFadeIn = true;
               this.credits.alpha = 0;
               if(this.credits.currentFrame == this.credits.totalFrames)
               {
                  this.credits.gotoAndStop(1);
               }
               else
               {
                  this.credits.nextFrame();
               }
            }
         }
         if(this.creditsFadeIn)
         {
            if(this.credits.alpha < 1)
            {
               this.credits.alpha += this.creditsFade;
            }
            else
            {
               this.creditsFadeIn = false;
               this.creditsFadeOut = false;
               this.credits.alpha = 1;
               this.creditsTimer = this.creditsTimer_total;
            }
         }
      }
      
      public function simulateSkipTipDelay() : void
      {
         if(this.level == 1)
         {
            this.nothing = false;
            if(this.nothing)
            {
               this.skipTipDelay = (this.scene + 1) * 1000 + this.currentSceneFrame;
            }
            if(this.inputIn("S",this.tasDataObject.data.scenes[this.scene].frames[this.currentSceneFrame].inputTexts))
            {
               if(this.skipTipDelay > 0)
               {
                  var _loc1_:con_7 = this;
                  var _loc2_:Number = _loc1_.skipTipDelay - 1;
                  _loc1_.skipTipDelay = _loc2_;
               }
            }
            else if(!this.inMainGame)
            {
               this.skipTipDelay = 0;
            }
         }
      }
      
      public function progressWonLevelTimer() : void
      {
         if(this.wonLevel && this.wonLevelTimer > 0)
         {
            var _loc1_:con_7 = this;
            var _loc2_:Number = _loc1_.wonLevelTimer - 1;
            _loc1_.wonLevelTimer = _loc2_;
         }
      }
      
      public function updateSpeeches() : void
      {
         if(this.speechOn && this.speechTimer > 0)
         {
            var _loc1_:con_7 = this;
            var _loc2_:Number = _loc1_.speechTimer - 1;
            _loc1_.speechTimer = _loc2_;
            if(this.speechBubblesOn && !this.doorOpenCutOn && !this.doorOpenCutOn_gold && this.speechTimer > this.speechTimer_min)
            {
               this.speechMc.alpha = this.speechAlpha;
            }
            this.flipSpeech();
         }
         else if(this.speechOn && this.speechTimer <= 0)
         {
            this.speechOn = false;
            this.speechMc.alpha = 0;
         }
         if(this.delayedSpeechOn && this.delayedSpeechTimer > 0)
         {
            _loc1_ = this;
            _loc2_ = _loc1_.delayedSpeechTimer - 1;
            _loc1_.delayedSpeechTimer = _loc2_;
         }
         else if(this.delayedSpeechOn && this.delayedSpeechTimer <= 0)
         {
            this.delayedSpeechOn = false;
            this.speechOn = true;
            this.speechTimer = this.speechTimer_total;
            if(this.speechBubblesOn && !this.doorOpenCutOn && !this.doorOpenCutOn_gold)
            {
               this.playSfx(this.sfx_speech);
               this.speechMc.alpha = this.speechAlpha;
            }
            this.speechMc.speechBubble.gotoAndStop(this.curSpeech);
            this.speechMc.speechBubbleShadow.gotoAndStop(this.curSpeech);
            this.flipSpeech();
         }
      }
      
      public function checkLevelComplete() : void
      {
         if(this.wonLevel && this.wonLevelTimer > 0)
         {
            var _loc1_:con_7 = this;
            var _loc2_:Number = _loc1_.wonLevelTimer - 1;
            _loc1_.wonLevelTimer = _loc2_;
         }
         else if(this.wonLevel && this.wonLevelTimer <= 0)
         {
            if(this.justLoaded && this.gotSaveData)
            {
               this.comment = "PUT THIS IN LOAD GAME FUNC";
               this.goToNextScene("fromContinue");
               this.loadGame();
            }
            else if(!this.wonGame)
            {
               this.nextLevel();
            }
         }
      }
      
      public function copyArray(param1:Number, param2:Array) : Array
      {
         var _loc3_:Number = 0;
         var _loc4_:Number = 0;
         var _loc5_:Number = 0;
         var _loc6_:Number = 0;
         var _loc7_:Array = new Array();
         if(param1 == 1)
         {
            _loc3_ = 0;
            while(_loc3_ < param2.length)
            {
               _loc7_[_loc3_] = param2[_loc3_];
               _loc3_++;
            }
         }
         else if(param1 == 2)
         {
            _loc3_ = 0;
            while(_loc3_ < param2.length)
            {
               _loc7_[_loc3_] = new Array();
               _loc4_ = 0;
               while(_loc4_ < param2[_loc3_].length)
               {
                  _loc7_[_loc3_][_loc4_] = param2[_loc3_][_loc4_];
                  _loc4_++;
               }
               _loc3_++;
            }
         }
         else if(param1 == 3)
         {
            _loc3_ = 0;
            while(_loc3_ < param2.length)
            {
               _loc7_[_loc3_] = new Array();
               _loc4_ = 0;
               while(_loc4_ < param2[_loc3_].length)
               {
                  _loc7_[_loc3_][_loc4_] = new Array();
                  _loc5_ = 0;
                  while(_loc5_ < param2[_loc3_][_loc4_].length)
                  {
                     _loc7_[_loc3_][_loc4_][_loc5_] = param2[_loc3_][_loc4_][_loc5_];
                     _loc5_++;
                  }
                  _loc4_++;
               }
               _loc3_++;
            }
         }
         else if(param1 == 4)
         {
            _loc3_ = 0;
            while(_loc3_ < param2.length)
            {
               _loc7_[_loc3_] = new Array();
               _loc4_ = 0;
               while(_loc4_ < param2[_loc3_].length)
               {
                  _loc7_[_loc3_][_loc4_] = new Array();
                  _loc5_ = 0;
                  while(_loc5_ < param2[_loc3_][_loc4_].length)
                  {
                     _loc7_[_loc3_][_loc4_][_loc5_] = new Array();
                     _loc6_ = 0;
                     while(_loc6_ < param2[_loc3_][_loc4_][_loc5_].length)
                     {
                        _loc7_[_loc3_][_loc4_][_loc5_][_loc6_] = param2[_loc3_][_loc4_][_loc5_][_loc6_];
                        _loc6_++;
                     }
                     _loc5_++;
                  }
                  _loc4_++;
               }
               _loc3_++;
            }
         }
         return _loc7_;
      }
      
      public function enumerateMapCol() : void
      {
         if(this.mapCol == "A")
         {
            this.mapCol_num = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(0))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         }
         else if(this.mapCol == "B")
         {
            this.mapCol_num = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(1))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         }
         else if(this.mapCol == "C")
         {
            this.mapCol_num = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(2))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         }
         else if(this.mapCol == "D")
         {
            this.mapCol_num = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(3))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         }
         else if(this.mapCol == "E")
         {
            this.mapCol_num = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(4))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         }
         else if(this.mapCol == "F")
         {
            this.mapCol_num = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(5))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         }
         else if(this.mapCol == "G")
         {
            this.mapCol_num = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(6))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         }
         else if(this.mapCol == "H")
         {
            this.mapCol_num = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(7))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         }
         else if(this.mapCol == "I")
         {
            this.mapCol_num = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(8))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         }
         else if(this.mapCol == "J")
         {
            this.mapCol_num = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(9))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         }
         else if(this.mapCol == "K")
         {
            this.mapCol_num = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(10))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         }
         else if(this.mapCol == "L")
         {
            this.mapCol_num = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(11))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         }
         else if(this.mapCol == "M")
         {
            this.mapCol_num = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(12))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         }
         else if(this.mapCol == "N")
         {
            this.mapCol_num = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(13))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         }
         else if(this.mapCol == "O")
         {
            this.mapCol_num = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(14))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         }
         else if(this.mapCol == "P")
         {
            this.mapCol_num = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(15))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         }
      }
      
      public function enumerateMapCol_any(param1:String) : Number
      {
         var _loc2_:Number = NaN;
         if(param1 == "A")
         {
            _loc2_ = 0;
         }
         else if(param1 == "B")
         {
            _loc2_ = 1;
         }
         else if(param1 == "C")
         {
            _loc2_ = 2;
         }
         else if(param1 == "D")
         {
            _loc2_ = 3;
         }
         else if(param1 == "E")
         {
            _loc2_ = 4;
         }
         else if(param1 == "F")
         {
            _loc2_ = 5;
         }
         else if(param1 == "G")
         {
            _loc2_ = 6;
         }
         else if(param1 == "H")
         {
            _loc2_ = 7;
         }
         else if(param1 == "I")
         {
            _loc2_ = 8;
         }
         else if(param1 == "J")
         {
            _loc2_ = 9;
         }
         else if(param1 == "K")
         {
            _loc2_ = 10;
         }
         else if(param1 == "L")
         {
            _loc2_ = 11;
         }
         else if(param1 == "M")
         {
            _loc2_ = 12;
         }
         else if(param1 == "N")
         {
            _loc2_ = 13;
         }
         else if(param1 == "O")
         {
            _loc2_ = 14;
         }
         else if(param1 == "P")
         {
            _loc2_ = 15;
         }
         return _loc2_;
      }
      
      public function startDoorOpenCut(param1:Number, param2:Boolean) : void
      {
         this.invincible = true;
         this.doorOpenCutKey = param1;
         this.doorOpenCutTimer = this.doorOpenCutTimer_total;
         if(param2 && !this.dontShowGoldCutAgain)
         {
            this.doorOpenCutOn_gold = true;
         }
         else
         {
            this.doorOpenCutOn = true;
         }
      }
      
      public function getEnemiesFrames() : void
      {
         this.enemiesFrames = new Array();
         this.enemies2Frames = new Array();
         this.enemies3Frames = new Array();
         this.enemies4Frames = new Array();
         var _loc1_:Number = 0;
         while(_loc1_ < this.enemiesStop.length)
         {
            this.enemiesFrames[_loc1_] = this.enemiesStop[_loc1_].currentFrame;
            this.enemies2Frames[_loc1_] = this.enemies2Stop[_loc1_].currentFrame;
            this.enemies3Frames[_loc1_] = this.enemies3Stop[_loc1_].currentFrame;
            this.enemies4Frames[_loc1_] = this.enemies4Stop[_loc1_].currentFrame;
            _loc1_++;
         }
      }
      
      public function recoverEnemiesFrames() : void
      {
         var _loc1_:Number = 0;
         while(_loc1_ < this.enemiesStop.length)
         {
            this.enemiesStop[_loc1_].gotoAndPlay(this.enemiesFrames[_loc1_]);
            this.enemies2Stop[_loc1_].gotoAndPlay(this.enemies2Frames[_loc1_]);
            this.enemies3Stop[_loc1_].gotoAndPlay(this.enemies3Frames[_loc1_]);
            this.enemies4Stop[_loc1_].gotoAndPlay(this.enemies4Frames[_loc1_]);
            _loc1_++;
         }
      }
      
      public function doorOpenCut() : void
      {
         var _loc1_:Number = NaN;
         if(!this.gamePaused)
         {
            if(this.doorOpenCutOn)
            {
               if(this.doorOpenCutTimer == this.doorOpenCutTimer_total - 10)
               {
                  this.getEnemiesFrames();
                  this.g.gotoAndStop("l" + this.level + "_" + this.mapKeys[this.level][this.doorOpenCutKey][2] + this.mapKeys[this.level][this.doorOpenCutKey][3]);
                  this.bars.levelText.text = "Level:  " + this.level + " - " + this.mapKeys[this.level][this.doorOpenCutKey][2] + this.mapKeys[this.level][this.doorOpenCutKey][3];
                  this.getGameElements();
                  this.addMapDiscovered(this.mapKeys[this.level][this.doorOpenCutKey][2],this.mapKeys[this.level][this.doorOpenCutKey][3]);
                  this.speechOn = false;
                  this.moveReady = false;
                  this.speechMc.alpha = 0;
                  this.player.alpha = 0;
                  this.player2.alpha = 0;
                  this.player3.alpha = 0;
                  this.player4.alpha = 0;
                  this.initCoins();
                  this.initKeys();
                  this.initPaint();
                  this.initEnemiesStop();
                  this.walls["d" + this.doorOpenCutKey].gotoAndStop(1);
               }
               else if(this.doorOpenCutTimer == this.doorOpenCutTimer_total - 20)
               {
                  this.walls["d" + this.doorOpenCutKey].gotoAndPlay(2);
                  this.mapKeys[this.level][this.doorOpenCutKey][4] = true;
                  this.mapKeys_temp[this.level][this.doorOpenCutKey][4] = true;
                  this.playSfx(this.sfx_door);
               }
               else if(this.doorOpenCutTimer <= 0)
               {
                  this.g.gotoAndStop("l" + this.level + "_" + this.mapCol + this.mapRow);
                  this.getGameElements();
                  this.updateBars();
                  this.keysMc["k" + this.doorOpenCutKey].alpha = 0;
                  this.moveReady = true;
                  this.doorOpenCutOn = false;
                  this.initCoins();
                  this.initKeys();
                  this.initPaint();
                  this.getWallTiles();
                  this.initEnemiesStop();
                  this.recoverEnemiesFrames();
                  this.invincible = false;
               }
               var _loc2_:con_7 = this;
               var _loc3_:Number = _loc2_.doorOpenCutTimer - 1;
               _loc2_.doorOpenCutTimer = _loc3_;
            }
            else if(this.doorOpenCutOn_gold)
            {
               if(this.doorOpenCutTimer == this.doorOpenCutTimer_total - 10)
               {
                  this.getEnemiesFrames();
                  this.g.gotoAndStop("l" + this.level + "_" + this.levelFinishes[this.level][0] + this.levelFinishes[this.level][1]);
                  this.bars.levelText.text = "Level:  " + this.level + " - " + this.levelFinishes[this.level][0] + this.levelFinishes[this.level][1];
                  this.getGameElements();
                  this.addMapDiscovered(this.levelFinishes[this.level][0],this.levelFinishes[this.level][1]);
                  this.speechOn = false;
                  this.moveReady = false;
                  this.speechMc.alpha = 0;
                  this.player.alpha = 0;
                  this.player2.alpha = 0;
                  this.player3.alpha = 0;
                  this.player4.alpha = 0;
                  this.initCoins();
                  this.initKeys();
                  this.initPaint();
                  this.initEnemiesStop();
               }
               else if(this.doorOpenCutTimer == this.doorOpenCutTimer_total - 20)
               {
                  this.walls.gd.play();
                  this.playSfx(this.sfx_door);
               }
               else if(this.doorOpenCutTimer <= 0)
               {
                  this.g.gotoAndStop("l" + this.level + "_" + this.mapCol + this.mapRow);
                  this.getGameElements();
                  this.updateBars();
                  this.moveReady = true;
                  this.doorOpenCutOn_gold = false;
                  this.justFinishedGoldCut = true;
                  this.initCoins();
                  this.initKeys();
                  this.initPaint();
                  this.getWallTiles();
                  this.initEnemiesStop();
                  this.recoverEnemiesFrames();
                  this.invincible = false;
                  _loc1_ = 0;
                  while(_loc1_ < this.maxChecks)
                  {
                     if(this.g["c" + _loc1_])
                     {
                        if(this.player.hitTestObject(this.g["c" + _loc1_]))
                        {
                           this.dontShowGoldCutAgain = true;
                        }
                     }
                     _loc1_++;
                  }
               }
               _loc2_ = this;
               _loc3_ = _loc2_.doorOpenCutTimer - 1;
               _loc2_.doorOpenCutTimer = _loc3_;
            }
         }
      }
      
      public function countCoins(param1:Number) : Number
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = 0;
         var _loc5_:Number = 0;
         while(_loc5_ < this.mapCoins[param1].length)
         {
            _loc2_ = 0;
            while(_loc2_ < this.mapCoins[param1][_loc5_].length)
            {
               _loc3_ = 0;
               while(_loc3_ < this.mapCoins[param1][_loc5_][_loc2_].length)
               {
                  _loc4_++;
                  _loc3_++;
               }
               _loc2_++;
            }
            _loc5_++;
         }
         return _loc4_;
      }
      
      public function playerTouchingEnemy() : Boolean
      {
         if(this.enemies.hitTestPoint(this.player.x,this.player.y,true))
         {
            return true;
         }
         if(this.enemies.hitTestPoint(this.player.x + this.player.width / this.enemyTolerance,this.player.y,true))
         {
            return true;
         }
         if(this.enemies.hitTestPoint(this.player.x - this.player.width / this.enemyTolerance,this.player.y,true))
         {
            return true;
         }
         if(this.enemies.hitTestPoint(this.player.x,this.player.y - this.player.height / this.enemyTolerance,true))
         {
            return true;
         }
         if(this.enemies.hitTestPoint(this.player.x,this.player.y + this.player.height / this.enemyTolerance,true))
         {
            return true;
         }
         if(this.enemies.hitTestPoint(this.player.x + this.player.width / this.enemyTolerance,this.player.y + this.player.height / this.enemyTolerance,true))
         {
            return true;
         }
         if(this.enemies.hitTestPoint(this.player.x - this.player.width / this.enemyTolerance,this.player.y + this.player.height / this.enemyTolerance,true))
         {
            return true;
         }
         if(this.enemies.hitTestPoint(this.player.x + this.player.width / this.enemyTolerance,this.player.y - this.player.height / this.enemyTolerance,true))
         {
            return true;
         }
         if(this.enemies.hitTestPoint(this.player.x - this.player.width / this.enemyTolerance,this.player.y - this.player.height / this.enemyTolerance,true))
         {
            return true;
         }
         return false;
      }
      
      public function hitEnemies() : void
      {
         if(this.moveReady && !this.invincible)
         {
            this.framesSinceHitEnemies = 0;
            this.updateBars();
            var _loc1_:con_7 = this;
            var _loc2_:Number = Number(_loc1_.hitEnemiesRunCount) + 1;
            _loc1_.hitEnemiesRunCount = _loc2_;
            if(this.playerTouchingEnemy())
            {
               this.writeEvent("death");
               this.die();
            }
            else
            {
               this.framesSinceSafe = 0;
               this.updateBars();
               _loc1_ = this;
               _loc2_ = Number(_loc1_.safeCount) + 1;
               _loc1_.safeCount = _loc2_;
            }
         }
      }
      
      public function getHitPoints() : Array
      {
         var a:Array = [false,false,false,false,false,false,false,false,false];
         if(this.enemies.hitTestPoint(this.player.x,this.player.y,true))
         {
            a[4] = true;
         }
         if(this.enemies.hitTestPoint(this.player.x + this.player.width / this.enemyTolerance,this.player.y,true))
         {
            a[7] = true;
         }
         if(this.enemies.hitTestPoint(this.player.x - this.player.width / this.enemyTolerance,this.player.y,true))
         {
            a[1] = true;
         }
         if(this.enemies.hitTestPoint(this.player.x,this.player.y - this.player.height / this.enemyTolerance,true))
         {
            a[3] = true;
         }
         if(this.enemies.hitTestPoint(this.player.x,this.player.y + this.player.height / this.enemyTolerance,true))
         {
            a[5] = true;
         }
         if(this.enemies.hitTestPoint(this.player.x + this.player.width / this.enemyTolerance,this.player.y + this.player.height / this.enemyTolerance,true))
         {
            a[8] = true;
         }
         if(this.enemies.hitTestPoint(this.player.x - this.player.width / this.enemyTolerance,this.player.y + this.player.height / this.enemyTolerance,true))
         {
            a[2] = true;
         }
         if(this.enemies.hitTestPoint(this.player.x + this.player.width / this.enemyTolerance,this.player.y - this.player.height / this.enemyTolerance,true))
         {
            a[6] = true;
         }
         if(this.enemies.hitTestPoint(this.player.x - this.player.width / this.enemyTolerance,this.player.y - this.player.height / this.enemyTolerance,true))
         {
            a[0] = true;
         }
         return a;
      }
      
      public function getHitColumnSymbol(hits:Array) : String
      {
         if(hits[0] == false && hits[1] == false && hits[2] == false)
         {
            return "0";
         }
         if(hits[0] == false && hits[1] == false && hits[2] == true)
         {
            return ".";
         }
         if(hits[0] == false && hits[1] == true && hits[2] == false)
         {
            return "-";
         }
         if(hits[0] == true && hits[1] == false && hits[2] == false)
         {
            return "\'";
         }
         if(hits[0] == false && hits[1] == true && hits[2] == true)
         {
            return ";";
         }
         if(hits[0] == true && hits[1] == false && hits[2] == true)
         {
            return "(";
         }
         if(hits[0] == true && hits[1] == true && hits[2] == false)
         {
            return ":";
         }
         if(hits[0] == true && hits[1] == true && hits[2] == true)
         {
            return "l";
         }
         return "e";
      }
      
      public function getWallTiles(param1:MovieClip = null) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:* = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         _loc2_ = 0;
         if(this.level != 6)
         {
            _loc3_ = -1;
            if(param1)
            {
               param1.close.gotoAndStop(2);
            }
            _loc4_ = 0;
            while(_loc4_ < this.mapKeys[this.level].length)
            {
               if(this.mapKeys[this.level][_loc4_][0] == this.mapCol && this.mapKeys[this.level][_loc4_][1] == this.mapRow && this.mapKeys[this.level][_loc4_][2] == this.mapCol && this.mapKeys[this.level][_loc4_][3] == this.mapRow)
               {
                  if(this.keysMc["k" + _loc4_].hitTestObject(this.curCheck))
                  {
                     _loc3_ = _loc4_;
                     this.walls["d" + _loc3_].y -= 1000;
                     break;
                  }
               }
               _loc4_++;
            }
         }
         this.wallTiles = new Array();
         _loc2_ = 0;
         while(_loc2_ < this.tilesVer)
         {
            this.wallTiles[_loc2_] = new Array();
            _loc5_ = 0;
            while(_loc5_ < this.tilesHor)
            {
               if(this.walls.hitTestPoint(_loc5_ * this.tileSize + this.halfTile,_loc2_ * this.tileSize + this.halfTile,true))
               {
                  this.wallTiles[_loc2_][_loc5_] = 1;
               }
               else
               {
                  this.wallTiles[_loc2_][_loc5_] = 0;
               }
               _loc5_++;
            }
            _loc2_++;
         }
         if(this.level != 6)
         {
            if(_loc3_ != -1)
            {
               this.walls["d" + _loc3_].y += 1000;
            }
            if(param1)
            {
               param1.close.gotoAndStop(1);
            }
         }
      }
      
      public function getPlayerBounds() : void
      {
         this.pT = Math.floor((this.player.y - this.playerSizeWalls / 2 + this.speed - 1) / this.tileSize);
         this.pB = Math.floor((this.player.y + this.playerSizeWalls / 2 - this.speed) / this.tileSize);
         this.pR = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Math
         .floor((this.player.x + this.playerSizeWalls / 2 - this.speed) / this.tileSize)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.pL = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Math
         .floor((this.player.x - this.playerSizeWalls / 2 + this.speed - 1) / this.tileSize)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.pTps = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Math
         .floor((this.player.y - this.playerSizeWalls / 2 - 1) / this.tileSize)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.pBps = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Math
         .floor((this.player.y + this.playerSizeWalls / 2) / this.tileSize)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.pRps = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Math
         .floor((this.player.x + this.playerSizeWalls / 2) / this.tileSize)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.pLps = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Math
         .floor((this.player.x - this.playerSizeWalls / 2 - 1) / this.tileSize)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.pTms = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Math
         .floor((this.player.y - this.playerSizeWalls / 2 + this.speed * 2 - 1) / this.tileSize)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.pBms = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Math
         .floor((this.player.y + this.playerSizeWalls / 2 - this.speed * 2) / this.tileSize)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.pRms = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Math
         .floor((this.player.x + this.playerSizeWalls / 2 - this.speed * 2) / this.tileSize)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.pLms = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Math
         .floor((this.player.x - this.playerSizeWalls / 2 + this.speed * 2 - 1) / this.tileSize)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.pTms2 = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Math
         .floor((this.player.y - this.playerSizeWalls / 2 + this.speed * 5 - 1) / this.tileSize)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.pBms2 = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Math
         .floor((this.player.y + this.playerSizeWalls / 2 - this.speed * 5) / this.tileSize)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.pRms2 = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Math
         .floor((this.player.x + this.playerSizeWalls / 2 - this.speed * 5) / this.tileSize)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.pLms2 = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Math
         .floor((this.player.x - this.playerSizeWalls / 2 + this.speed * 5 - 1) / this.tileSize)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
      }
      
      public function getAbleMove() : void
      {
         this.getPlayerBounds();
         if(this.wallTiles[this.pTps][this.pR] == 0 && this.wallTiles[this.pTps][this.pL] == 0)
         {
            this.aT = true;
         }
         else
         {
            this.aT = false;
         }
         if(this.wallTiles[this.pBps][this.pR] == 0 && this.wallTiles[this.pBps][this.pL] == 0)
         {
            this.aB = true;
         }
         else
         {
            this.aB = false;
         }
         if(this.wallTiles[this.pT][this.pRps] == 0 && this.wallTiles[this.pB][this.pRps] == 0)
         {
            this.aR = true;
         }
         else
         {
            this.aR = false;
         }
         if(this.wallTiles[this.pT][this.pLps] == 0 && this.wallTiles[this.pB][this.pLps] == 0)
         {
            this.aL = true;
         }
         else
         {
            this.aL = false;
         }
         if(this.wallTiles[this.pTps][this.pRps] == 0 && this.wallTiles[this.pTps][this.pLms] == 0 && this.wallTiles[this.pBms][this.pRps] == 0)
         {
            this.aTR = true;
         }
         else
         {
            this.aTR = false;
         }
         if(this.wallTiles[this.pTps][this.pRms] == 0 && this.wallTiles[this.pTps][this.pLps] == 0 && this.wallTiles[this.pBms][this.pLps] == 0)
         {
            this.aTL = true;
         }
         else
         {
            this.aTL = false;
         }
         if(this.wallTiles[this.pBps][this.pRps] == 0 && this.wallTiles[this.pBps][this.pLms] == 0 && this.wallTiles[this.pTms][this.pRps] == 0)
         {
            this.aBR = true;
         }
         else
         {
            this.aBR = false;
         }
         if(this.wallTiles[this.pBps][this.pRms] == 0 && this.wallTiles[this.pBps][this.pLps] == 0 && this.wallTiles[this.pTms][this.pLps] == 0)
         {
            this.aBL = true;
         }
         else
         {
            this.aBL = false;
         }
      }
      
      public function calculateMovement() : void
      {
         var inputs:Array = [];
         var inputTexts:Array = [];
         var i:Number = 0;
         var moveOptions:Array = [];
         this.playerPreviousX = this.player.x;
         this.playerPreviousY = this.player.y;
         if(this.tasMode == "read")
         {
            inputTexts = this.tasDataObject.data.scenes[this.scene].frames[this.currentSceneFrame].inputTexts;
            inputs = this.getBooleanInputs(inputTexts);
            this.movement(inputs);
         }
         else if(this.tasMode == "write")
         {
            inputTexts = this.simplifyInputs(this.getPressedKeys());
            inputs = this.getBooleanInputs(inputTexts);
            if(this.safeMode && !this.invincible)
            {
               moveOptions = this.getMovementOptions(inputs);
               i = 0;
               while(i < moveOptions.length)
               {
                  if(this.testMove(moveOptions[i]))
                  {
                     inputs = moveOptions[i];
                     break;
                  }
                  i++;
               }
            }
            this.movement(inputs);
            inputTexts = this.removeInput("U",inputTexts);
            inputTexts = this.removeInput("D",inputTexts);
            inputTexts = this.removeInput("L",inputTexts);
            inputTexts = this.removeInput("R",inputTexts);
            if(inputs[0])
            {
               inputTexts.push("U");
            }
            if(inputs[1])
            {
               inputTexts.push("D");
            }
            if(inputs[2])
            {
               inputTexts.push("L");
            }
            if(inputs[3])
            {
               inputTexts.push("R");
            }
            this.writeInputsAsText(inputTexts);
         }
         this.speechMc.x = this.player.x;
         this.speechMc.y = this.player.y;
      }
      
      public function getMoveType(inputs:Array) : Number
      {
         return Number(inputs[0]) + Number(inputs[1]) + Number(inputs[2]) + Number(inputs[3]);
      }
      
      public function getMovementOptions(inputs:Array) : Array
      {
         var moveType:Number = this.getMoveType(inputs);
         var options:Array = [inputs];
         var k:Number = 0;
         var d:Array = new Array();
         if(moveType == 0)
         {
            options = [[false,false,false,false],[true,false,false,false],[false,true,false,false],[false,false,true,false],[false,false,false,true],[true,false,true,false],[true,false,false,true],[false,true,true,false],[false,true,false,true]];
         }
         if(moveType == 1)
         {
            if(inputs[0] == inputs[1])
            {
               k = 0;
            }
            else
            {
               k = 2;
            }
            d = this.copyArray(1,inputs);
            d[k] = true;
            options.push(this.copyArray(1,d));
            d = this.copyArray(1,inputs);
            d[k + 1] = true;
            options.push(this.copyArray(1,d));
            options.push([false,false,false,false]);
            d = [false,false,false,false];
            d[k] = true;
            options.push(this.copyArray(1,d));
            d = [false,false,false,false];
            d[k + 1] = true;
            options.push(this.copyArray(1,d));
            d[0] = !inputs[0];
            d[1] = !inputs[1];
            d[2] = !inputs[2];
            d[3] = !inputs[3];
            d[k] = false;
            options.push(this.copyArray(1,d));
            d[0] = !inputs[0];
            d[1] = !inputs[1];
            d[2] = !inputs[2];
            d[3] = !inputs[3];
            d[k + 1] = false;
            options.push(this.copyArray(1,d));
            d[0] = !inputs[0];
            d[1] = !inputs[1];
            d[2] = !inputs[2];
            d[3] = !inputs[3];
            d[k] = false;
            d[k + 1] = false;
            options.push(this.copyArray(1,d));
         }
         if(moveType == 2)
         {
            d = this.copyArray(1,inputs);
            d[0] = false;
            d[1] = false;
            options.push(this.copyArray(1,d));
            d = this.copyArray(1,inputs);
            d[2] = false;
            d[3] = false;
            options.push(this.copyArray(1,d));
            options.push([false,false,false,false]);
            d = this.copyArray(1,inputs);
            d[0] = !inputs[0];
            d[1] = !inputs[1];
            options.push(this.copyArray(1,d));
            d = this.copyArray(1,inputs);
            d[2] = !inputs[2];
            d[3] = !inputs[3];
            options.push(this.copyArray(1,d));
            d = this.copyArray(1,inputs);
            d[0] = !inputs[0];
            d[1] = !inputs[1];
            d[2] = false;
            d[3] = false;
            options.push(this.copyArray(1,d));
            d = this.copyArray(1,inputs);
            d[0] = false;
            d[1] = false;
            d[2] = !inputs[2];
            d[3] = !inputs[3];
            options.push(this.copyArray(1,d));
            d = this.copyArray(1,inputs);
            d[0] = !inputs[0];
            d[1] = !inputs[1];
            d[2] = !inputs[2];
            d[3] = !inputs[3];
            options.push(this.copyArray(1,d));
         }
         return options;
      }
      
      public function inputsToText(inputs:Array) : String
      {
         var t:String = "";
         if(inputs[0])
         {
            t += "U";
         }
         if(inputs[1])
         {
            t += "D";
         }
         if(inputs[2])
         {
            t += "L";
         }
         if(inputs[3])
         {
            t += "R";
         }
         if(t == "")
         {
            t = "S";
         }
         return t;
      }
      
      public function inputsArrayToText(options:Array) : String
      {
         var s:String = "";
         var i:Number = 0;
         while(i < options.length)
         {
            s += this.inputsToText(options[i]);
            s += "-";
            i++;
         }
         return s;
      }
      
      public function testMove(inputs:Array) : Boolean
      {
         this.movement(inputs);
         var safe:Boolean = true;
         if(this.playerTouchingEnemy())
         {
            safe = false;
         }
         this.player.x = this.playerPreviousX;
         this.player.y = this.playerPreviousY;
         return safe;
      }
      
      public function simplifyInputs(inputs:Array) : Array
      {
         if(this.inputIn("U",inputs) && this.inputIn("D",inputs))
         {
            inputs = this.removeInput("U",inputs);
            inputs = this.removeInput("D",inputs);
         }
         if(this.inputIn("L",inputs) && this.inputIn("R",inputs))
         {
            inputs = this.removeInput("L",inputs);
            inputs = this.removeInput("R",inputs);
         }
         return inputs;
      }
      
      public function inputIn(inputCode:String, inputs:Array) : Boolean
      {
         var i:Number = 0;
         while(i < inputs.length)
         {
            if(inputs[i] == inputCode)
            {
               return true;
            }
            i++;
         }
         return false;
      }
      
      public function removeInput(inputCode:String, inputs:Array) : Array
      {
         var i:Number = 0;
         while(i < inputs.length)
         {
            if(inputs[i] == inputCode)
            {
               inputs.splice(i,1);
               return inputs;
            }
            i++;
         }
         return inputs;
      }
      
      public function getBooleanInputs(inputTexts:Array) : Array
      {
         var inputs:Array = [false,false,false,false];
         if(this.inputIn("U",inputTexts))
         {
            inputs[0] = true;
         }
         if(this.inputIn("D",inputTexts))
         {
            inputs[1] = true;
         }
         if(this.inputIn("L",inputTexts))
         {
            inputs[2] = true;
         }
         if(this.inputIn("R",inputTexts))
         {
            inputs[3] = true;
         }
         return inputs;
      }
      
      public function movement(inputs:Array) : void
      {
         var moveUp:Boolean = Boolean(inputs[0]);
         var moveDown:Boolean = Boolean(inputs[1]);
         var moveLeft:Boolean = Boolean(inputs[2]);
         var moveRight:Boolean = Boolean(inputs[3]);
         if(this.moveReady && this.inMainGame)
         {
            this.skipFirstMove = false;
            this.getAbleMove();
            if(moveUp && moveRight && this.aTR && !this.jBL && !((moveLeft || moveDown) && (!this.aB || !this.aL)))
            {
               this.getAbleMove();
               if(!this.aTL)
               {
                  this.jTR = true;
                  this.jTL = false;
                  this.jBR = false;
                  this.jBL = false;
               }
               else
               {
                  this.jTR = false;
                  this.jTL = false;
                  this.jBR = false;
                  this.jBL = false;
               }
               this.player.y -= this.speed - 1;
               this.speechMc.y -= this.speed - 1;
               this.player.x += this.speed - 1;
               this.speechMc.x += this.speed - 1;
               this.getAbleMove();
               while(!this.aTR)
               {
                  var _loc6_:MovieClip = this.player;
                  var _loc7_:Number = _loc6_.y + 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.y + 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.x - 1;
                  _loc6_.x = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.x - 1;
                  _loc6_.x = _loc7_;
                  this.getAbleMove();
               }
               _loc6_ = this.player;
               _loc7_ = _loc6_.y - 1;
               _loc6_.y = _loc7_;
               _loc6_ = this.speechMc;
               _loc7_ = _loc6_.y - 1;
               _loc6_.y = _loc7_;
               this.getAbleMove();
               if(this.aT)
               {
                  this.skipFirstMove = true;
               }
               _loc6_ = this.player;
               _loc7_ = _loc6_.x + 1;
               _loc6_.x = _loc7_;
               _loc6_ = this.speechMc;
               _loc7_ = _loc6_.x + 1;
               _loc6_.x = _loc7_;
               this.getAbleMove();
               if(this.aR)
               {
                  this.skipFirstMove = true;
               }
               if(this.skipFirstMove)
               {
                  this.skipFirstMove = false;
               }
               else if(!this.aTR && this.aT)
               {
                  this.player.y -= this.speed;
                  this.speechMc.y -= this.speed;
                  this.getAbleMove();
                  while(!this.aT)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.y + 1;
                     _loc6_.y = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.y + 1;
                     _loc6_.y = _loc7_;
                     this.getAbleMove();
                  }
               }
               else if(!this.aTR && this.aR)
               {
                  this.player.x += this.speed;
                  this.speechMc.x += this.speed;
                  this.getAbleMove();
                  while(!this.aR)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.x - 1;
                     _loc6_.x = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.x - 1;
                     _loc6_.x = _loc7_;
                     this.getAbleMove();
                  }
               }
               if(this.wallTiles[this.pT][this.pRps] == 1)
               {
                  while(this.wallTiles[this.pT][this.pRps] == 1)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.x - 1;
                     _loc6_.x = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.x - 1;
                     _loc6_.x = _loc7_;
                     this.getAbleMove();
                  }
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.x + 1;
                  _loc6_.x = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.x + 1;
                  _loc6_.x = _loc7_;
               }
               else if(this.wallTiles[this.pT][this.pLps] == 1)
               {
                  while(this.wallTiles[this.pT][this.pLps] == 1)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.x + 1;
                     _loc6_.x = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.x + 1;
                     _loc6_.x = _loc7_;
                     this.getAbleMove();
                  }
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.x - 1;
                  _loc6_.x = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.x - 1;
                  _loc6_.x = _loc7_;
               }
               if(this.wallTiles[this.pTps][this.pR] == 1)
               {
                  while(this.wallTiles[this.pTps][this.pR] == 1)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.y + 1;
                     _loc6_.y = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.y + 1;
                     _loc6_.y = _loc7_;
                     this.getAbleMove();
                  }
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.y - 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.y - 1;
                  _loc6_.y = _loc7_;
               }
               else if(this.wallTiles[this.pBps][this.pR] == 1)
               {
                  while(this.wallTiles[this.pBps][this.pR] == 1)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.y - 1;
                     _loc6_.y = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.y - 1;
                     _loc6_.y = _loc7_;
                     this.getAbleMove();
                  }
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.y + 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.y + 1;
                  _loc6_.y = _loc7_;
               }
            }
            else if(moveUp && moveLeft && this.aTL && !this.jBR && !((moveRight || moveDown) && (!this.aB || !this.aR)))
            {
               this.getAbleMove();
               if(!this.aTR)
               {
                  this.jTR = false;
                  this.jTL = true;
                  this.jBR = false;
                  this.jBL = false;
               }
               else
               {
                  this.jTR = false;
                  this.jTL = false;
                  this.jBR = false;
                  this.jBL = false;
               }
               this.player.y -= this.speed - 1;
               this.speechMc.y -= this.speed - 1;
               this.player.x -= this.speed - 1;
               this.speechMc.x -= this.speed - 1;
               this.getAbleMove();
               while(!this.aTL)
               {
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.y + 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.y + 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.x + 1;
                  _loc6_.x = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.x + 1;
                  _loc6_.x = _loc7_;
                  this.getAbleMove();
               }
               _loc6_ = this.player;
               _loc7_ = _loc6_.y - 1;
               _loc6_.y = _loc7_;
               _loc6_ = this.speechMc;
               _loc7_ = _loc6_.y - 1;
               _loc6_.y = _loc7_;
               this.getAbleMove();
               if(this.aT)
               {
                  this.skipFirstMove = true;
               }
               _loc6_ = this.player;
               _loc7_ = _loc6_.x - 1;
               _loc6_.x = _loc7_;
               _loc6_ = this.speechMc;
               _loc7_ = _loc6_.x - 1;
               _loc6_.x = _loc7_;
               this.getAbleMove();
               if(this.aL)
               {
                  this.skipFirstMove = true;
               }
               if(this.skipFirstMove)
               {
                  this.skipFirstMove = false;
               }
               else if(!this.aTL && this.aT)
               {
                  this.player.y -= this.speed;
                  this.speechMc.y -= this.speed;
                  this.getAbleMove();
                  while(!this.aT)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.y + 1;
                     _loc6_.y = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.y + 1;
                     _loc6_.y = _loc7_;
                     this.getAbleMove();
                  }
               }
               else if(!this.aTL && this.aR)
               {
                  this.player.x -= this.speed;
                  this.speechMc.x -= this.speed;
                  this.getAbleMove();
                  while(!this.aR)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.x + 1;
                     _loc6_.x = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.x + 1;
                     _loc6_.x = _loc7_;
                     this.getAbleMove();
                  }
               }
               if(this.wallTiles[this.pT][this.pRps] == 1)
               {
                  while(this.wallTiles[this.pT][this.pRps] == 1)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.x - 1;
                     _loc6_.x = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.x - 1;
                     _loc6_.x = _loc7_;
                     this.getAbleMove();
                  }
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.x + 1;
                  _loc6_.x = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.x + 1;
                  _loc6_.x = _loc7_;
               }
               else if(this.wallTiles[this.pT][this.pLps] == 1)
               {
                  while(this.wallTiles[this.pT][this.pLps] == 1)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.x + 1;
                     _loc6_.x = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.x + 1;
                     _loc6_.x = _loc7_;
                     this.getAbleMove();
                  }
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.x - 1;
                  _loc6_.x = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.x - 1;
                  _loc6_.x = _loc7_;
               }
               if(this.wallTiles[this.pTps][this.pL] == 1)
               {
                  while(this.wallTiles[this.pTps][this.pL] == 1)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.y + 1;
                     _loc6_.y = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.y + 1;
                     _loc6_.y = _loc7_;
                     this.getAbleMove();
                  }
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.y - 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.y - 1;
                  _loc6_.y = _loc7_;
               }
               else if(this.wallTiles[this.pBps][this.pL] == 1)
               {
                  while(this.wallTiles[this.pBps][this.pL] == 1)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.y - 1;
                     _loc6_.y = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.y - 1;
                     _loc6_.y = _loc7_;
                     this.getAbleMove();
                  }
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.y + 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.y + 1;
                  _loc6_.y = _loc7_;
               }
            }
            else if(moveDown && moveRight && this.aBR && !this.jTL && !((moveLeft || moveUp) && (!this.aT || !this.aL)))
            {
               this.getAbleMove();
               if(!this.aBL)
               {
                  this.jTR = false;
                  this.jTL = false;
                  this.jBR = true;
                  this.jBL = false;
               }
               else
               {
                  this.jTR = false;
                  this.jTL = false;
                  this.jBR = false;
                  this.jBL = false;
               }
               this.player.y += this.speed - 1;
               this.speechMc.y += this.speed - 1;
               this.player.x += this.speed - 1;
               this.speechMc.x += this.speed - 1;
               this.getAbleMove();
               while(!this.aBR)
               {
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.y - 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.y - 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.x - 1;
                  _loc6_.x = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.x - 1;
                  _loc6_.x = _loc7_;
                  this.getAbleMove();
               }
               _loc6_ = this.player;
               _loc7_ = _loc6_.y + 1;
               _loc6_.y = _loc7_;
               _loc6_ = this.speechMc;
               _loc7_ = _loc6_.y + 1;
               _loc6_.y = _loc7_;
               this.getAbleMove();
               if(this.aB)
               {
                  this.skipFirstMove = true;
               }
               _loc6_ = this.player;
               _loc7_ = _loc6_.x + 1;
               _loc6_.x = _loc7_;
               _loc6_ = this.speechMc;
               _loc7_ = _loc6_.x + 1;
               _loc6_.x = _loc7_;
               this.getAbleMove();
               if(this.aR)
               {
                  this.skipFirstMove = true;
               }
               if(this.skipFirstMove)
               {
                  this.skipFirstMove = false;
               }
               else if(!this.aBR && this.aB)
               {
                  this.player.y += this.speed;
                  this.speechMc.y += this.speed;
                  this.getAbleMove();
                  while(!this.aB)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.y - 1;
                     _loc6_.y = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.y - 1;
                     _loc6_.y = _loc7_;
                     this.getAbleMove();
                  }
               }
               else if(!this.aBR && this.aR)
               {
                  this.player.x += this.speed;
                  this.speechMc.x += this.speed;
                  this.getAbleMove();
                  while(!this.aR)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.x - 1;
                     _loc6_.x = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.x - 1;
                     _loc6_.x = _loc7_;
                     this.getAbleMove();
                  }
               }
               if(this.wallTiles[this.pB][this.pRps] == 1)
               {
                  while(this.wallTiles[this.pB][this.pRps] == 1)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.x - 1;
                     _loc6_.x = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.x - 1;
                     _loc6_.x = _loc7_;
                     this.getAbleMove();
                  }
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.x + 1;
                  _loc6_.x = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.x + 1;
                  _loc6_.x = _loc7_;
               }
               else if(this.wallTiles[this.pB][this.pLps] == 1)
               {
                  while(this.wallTiles[this.pB][this.pLps] == 1)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.x + 1;
                     _loc6_.x = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.x + 1;
                     _loc6_.x = _loc7_;
                     this.getAbleMove();
                  }
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.x - 1;
                  _loc6_.x = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.x - 1;
                  _loc6_.x = _loc7_;
               }
               if(this.wallTiles[this.pTps][this.pR] == 1)
               {
                  while(this.wallTiles[this.pTps][this.pR] == 1)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.y + 1;
                     _loc6_.y = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.y + 1;
                     _loc6_.y = _loc7_;
                     this.getAbleMove();
                  }
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.y - 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.y - 1;
                  _loc6_.y = _loc7_;
               }
               else if(this.wallTiles[this.pBps][this.pR] == 1)
               {
                  while(this.wallTiles[this.pBps][this.pR] == 1)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.y - 1;
                     _loc6_.y = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.y - 1;
                     _loc6_.y = _loc7_;
                     this.getAbleMove();
                  }
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.y + 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.y + 1;
                  _loc6_.y = _loc7_;
               }
            }
            else if(moveDown && moveLeft && this.aBL && !this.jTR && !((moveRight || moveUp) && (!this.aT || !this.aR)))
            {
               this.getAbleMove();
               if(!this.aBR)
               {
                  this.jTR = false;
                  this.jTL = false;
                  this.jBR = false;
                  this.jBL = true;
               }
               else
               {
                  this.jTR = false;
                  this.jTL = false;
                  this.jBR = false;
                  this.jBL = false;
               }
               this.player.y += this.speed - 1;
               this.speechMc.y += this.speed - 1;
               this.player.x -= this.speed - 1;
               this.speechMc.x -= this.speed - 1;
               this.getAbleMove();
               while(!this.aBL)
               {
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.y - 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.y - 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.x + 1;
                  _loc6_.x = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.x + 1;
                  _loc6_.x = _loc7_;
                  this.getAbleMove();
               }
               _loc6_ = this.player;
               _loc7_ = _loc6_.y + 1;
               _loc6_.y = _loc7_;
               _loc6_ = this.speechMc;
               _loc7_ = _loc6_.y + 1;
               _loc6_.y = _loc7_;
               this.getAbleMove();
               if(this.aB)
               {
                  this.skipFirstMove = true;
               }
               _loc6_ = this.player;
               _loc7_ = _loc6_.x - 1;
               _loc6_.x = _loc7_;
               _loc6_ = this.speechMc;
               _loc7_ = _loc6_.x - 1;
               _loc6_.x = _loc7_;
               this.getAbleMove();
               if(this.aL)
               {
                  this.skipFirstMove = true;
               }
               if(this.skipFirstMove)
               {
                  this.skipFirstMove = false;
               }
               else if(!this.aBL && this.aB)
               {
                  this.player.y += this.speed;
                  this.speechMc.y += this.speed;
                  this.getAbleMove();
                  while(!this.aB)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.y - 1;
                     _loc6_.y = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.y - 1;
                     _loc6_.y = _loc7_;
                     this.getAbleMove();
                  }
               }
               else if(!this.aBL && this.aL)
               {
                  this.player.x -= this.speed;
                  this.speechMc.x -= this.speed;
                  this.getAbleMove();
                  while(!this.aL)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.x + 1;
                     _loc6_.x = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.x + 1;
                     _loc6_.x = _loc7_;
                     this.getAbleMove();
                  }
               }
               if(this.wallTiles[this.pB][this.pRps] == 1)
               {
                  while(this.wallTiles[this.pB][this.pRps] == 1)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.x - 1;
                     _loc6_.x = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.x - 1;
                     _loc6_.x = _loc7_;
                     this.getAbleMove();
                  }
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.x + 1;
                  _loc6_.x = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.x + 1;
                  _loc6_.x = _loc7_;
               }
               else if(this.wallTiles[this.pB][this.pLps] == 1)
               {
                  while(this.wallTiles[this.pB][this.pLps] == 1)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.x + 1;
                     _loc6_.x = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.x + 1;
                     _loc6_.x = _loc7_;
                     this.getAbleMove();
                  }
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.x - 1;
                  _loc6_.x = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.x - 1;
                  _loc6_.x = _loc7_;
               }
               if(this.wallTiles[this.pTps][this.pL] == 1)
               {
                  while(this.wallTiles[this.pTps][this.pL] == 1)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.y + 1;
                     _loc6_.y = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.y + 1;
                     _loc6_.y = _loc7_;
                     this.getAbleMove();
                  }
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.y - 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.y - 1;
                  _loc6_.y = _loc7_;
               }
               else if(this.wallTiles[this.pBps][this.pL] == 1)
               {
                  while(this.wallTiles[this.pBps][this.pL] == 1)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.y - 1;
                     _loc6_.y = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.y - 1;
                     _loc6_.y = _loc7_;
                     this.getAbleMove();
                  }
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.y + 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.y + 1;
                  _loc6_.y = _loc7_;
               }
            }
            else if(moveUp && this.aT)
            {
               this.jTR = false;
               this.jTL = false;
               this.jBR = false;
               this.jBL = false;
               this.player.y -= this.speed;
               this.speechMc.y -= this.speed;
               this.getAbleMove();
               while(!this.aT)
               {
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.y + 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.y + 1;
                  _loc6_.y = _loc7_;
                  this.getAbleMove();
               }
               _loc6_ = this.player;
               _loc7_ = _loc6_.y - 1;
               _loc6_.y = _loc7_;
               _loc6_ = this.speechMc;
               _loc7_ = _loc6_.y - 1;
               _loc6_.y = _loc7_;
               this.getAbleMove();
               if(this.aT)
               {
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.y + 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.y + 1;
                  _loc6_.y = _loc7_;
               }
               if(this.wallTiles[this.pT][this.pRps] == 1)
               {
                  while(this.wallTiles[this.pT][this.pRps] == 1)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.x - 1;
                     _loc6_.x = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.x - 1;
                     _loc6_.x = _loc7_;
                     this.getAbleMove();
                  }
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.x + 1;
                  _loc6_.x = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.x + 1;
                  _loc6_.x = _loc7_;
               }
               else if(this.wallTiles[this.pT][this.pLps] == 1)
               {
                  while(this.wallTiles[this.pT][this.pLps] == 1)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.x + 1;
                     _loc6_.x = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.x + 1;
                     _loc6_.x = _loc7_;
                     this.getAbleMove();
                  }
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.x - 1;
                  _loc6_.x = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.x - 1;
                  _loc6_.x = _loc7_;
               }
            }
            else if(moveDown && this.aB && !(moveUp && !this.aT))
            {
               this.jTR = false;
               this.jTL = false;
               this.jBR = false;
               this.jBL = false;
               this.player.y += this.speed;
               this.speechMc.y += this.speed;
               this.getAbleMove();
               while(!this.aB)
               {
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.y - 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.y - 1;
                  _loc6_.y = _loc7_;
                  this.getAbleMove();
               }
               _loc6_ = this.player;
               _loc7_ = _loc6_.y + 1;
               _loc6_.y = _loc7_;
               _loc6_ = this.speechMc;
               _loc7_ = _loc6_.y + 1;
               _loc6_.y = _loc7_;
               this.getAbleMove();
               if(this.aB)
               {
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.y - 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.y - 1;
                  _loc6_.y = _loc7_;
               }
               if(this.wallTiles[this.pB][this.pRps] == 1)
               {
                  while(this.wallTiles[this.pB][this.pRps] == 1)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.x - 1;
                     _loc6_.x = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.x - 1;
                     _loc6_.x = _loc7_;
                     this.getAbleMove();
                  }
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.x + 1;
                  _loc6_.x = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.x + 1;
                  _loc6_.x = _loc7_;
               }
               else if(this.wallTiles[this.pB][this.pLps] == 1)
               {
                  while(this.wallTiles[this.pB][this.pLps] == 1)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.x + 1;
                     _loc6_.x = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.x + 1;
                     _loc6_.x = _loc7_;
                     this.getAbleMove();
                  }
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.x - 1;
                  _loc6_.x = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.x - 1;
                  _loc6_.x = _loc7_;
               }
            }
            else if(moveRight && this.aR)
            {
               this.jTR = false;
               this.jTL = false;
               this.jBR = false;
               this.jBL = false;
               this.player.x += this.speed;
               this.speechMc.x += this.speed;
               this.getAbleMove();
               while(!this.aR)
               {
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.x - 1;
                  _loc6_.x = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.x - 1;
                  _loc6_.x = _loc7_;
                  this.getAbleMove();
               }
               _loc6_ = this.player;
               _loc7_ = _loc6_.x + 1;
               _loc6_.x = _loc7_;
               _loc6_ = this.speechMc;
               _loc7_ = _loc6_.x + 1;
               _loc6_.x = _loc7_;
               this.getAbleMove();
               if(this.aR)
               {
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.x - 1;
                  _loc6_.x = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.x - 1;
                  _loc6_.x = _loc7_;
               }
               if(this.wallTiles[this.pTps][this.pR] == 1)
               {
                  while(this.wallTiles[this.pTps][this.pR] == 1)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.y + 1;
                     _loc6_.y = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.y + 1;
                     _loc6_.y = _loc7_;
                     this.getAbleMove();
                  }
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.y - 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.y - 1;
                  _loc6_.y = _loc7_;
               }
               else if(this.wallTiles[this.pBps][this.pR] == 1)
               {
                  while(this.wallTiles[this.pBps][this.pR] == 1)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.y - 1;
                     _loc6_.y = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.y - 1;
                     _loc6_.y = _loc7_;
                     this.getAbleMove();
                  }
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.y + 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.y + 1;
                  _loc6_.y = _loc7_;
               }
            }
            else if(moveLeft && this.aL && !(moveRight && !this.aR))
            {
               this.jTR = false;
               this.jTL = false;
               this.jBR = false;
               this.jBL = false;
               this.player.x -= this.speed;
               this.speechMc.x -= this.speed;
               this.getAbleMove();
               while(!this.aL)
               {
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.x + 1;
                  _loc6_.x = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.x + 1;
                  _loc6_.x = _loc7_;
                  this.getAbleMove();
               }
               _loc6_ = this.player;
               _loc7_ = _loc6_.x - 1;
               _loc6_.x = _loc7_;
               _loc6_ = this.speechMc;
               _loc7_ = _loc6_.x - 1;
               _loc6_.x = _loc7_;
               this.getAbleMove();
               if(this.aL)
               {
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.x + 1;
                  _loc6_.x = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.x + 1;
                  _loc6_.x = _loc7_;
               }
               if(this.wallTiles[this.pTps][this.pL] == 1)
               {
                  while(this.wallTiles[this.pTps][this.pL] == 1)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.y + 1;
                     _loc6_.y = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.y + 1;
                     _loc6_.y = _loc7_;
                     this.getAbleMove();
                  }
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.y - 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.y - 1;
                  _loc6_.y = _loc7_;
               }
               else if(this.wallTiles[this.pBps][this.pL] == 1)
               {
                  while(this.wallTiles[this.pBps][this.pL] == 1)
                  {
                     _loc6_ = this.player;
                     _loc7_ = _loc6_.y - 1;
                     _loc6_.y = _loc7_;
                     _loc6_ = this.speechMc;
                     _loc7_ = _loc6_.y - 1;
                     _loc6_.y = _loc7_;
                     this.getAbleMove();
                  }
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.y + 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.y + 1;
                  _loc6_.y = _loc7_;
               }
            }
            else if(moveUp)
            {
               this.jTR = false;
               this.jTL = false;
               this.jBR = false;
               this.jBL = false;
               if(this.wallTiles[this.pTps][this.pRps] == 1 && this.wallTiles[this.pTps][this.pRms2] == 0)
               {
                  this.player.x -= this.speed;
                  this.speechMc.x -= this.speed;
                  this.getAbleMove();
               }
               else if(this.wallTiles[this.pTps][this.pLps] == 1 && this.wallTiles[this.pTps][this.pLms2] == 0)
               {
                  this.player.x += this.speed;
                  this.speechMc.x += this.speed;
                  this.getAbleMove();
               }
            }
            else if(moveDown && !(moveUp && !this.aT))
            {
               this.jTR = false;
               this.jTL = false;
               this.jBR = false;
               this.jBL = false;
               if(this.wallTiles[this.pBps][this.pRps] == 1 && this.wallTiles[this.pBps][this.pRms2] == 0)
               {
                  this.player.x -= this.speed;
                  this.speechMc.x -= this.speed;
                  this.getAbleMove();
               }
               else if(this.wallTiles[this.pBps][this.pLps] == 1 && this.wallTiles[this.pBps][this.pLms2] == 0)
               {
                  this.player.x += this.speed;
                  this.speechMc.x += this.speed;
                  this.getAbleMove();
               }
            }
            else if(moveRight)
            {
               this.jTR = false;
               this.jTL = false;
               this.jBR = false;
               this.jBL = false;
               if(this.wallTiles[this.pTps][this.pRps] == 1 && this.wallTiles[this.pTms2][this.pRps] == 0)
               {
                  this.player.y += this.speed;
                  this.speechMc.y += this.speed;
                  this.getAbleMove();
               }
               else if(this.wallTiles[this.pBps][this.pRps] == 1 && this.wallTiles[this.pBms2][this.pRps] == 0)
               {
                  this.player.y -= this.speed;
                  this.speechMc.y -= this.speed;
                  this.getAbleMove();
               }
            }
            else if(moveLeft && !(moveRight && !this.aR))
            {
               this.jTR = false;
               this.jTL = false;
               this.jBR = false;
               this.jBL = false;
               if(this.wallTiles[this.pTps][this.pLps] == 1 && this.wallTiles[this.pTms2][this.pLps] == 0)
               {
                  this.player.y += this.speed;
                  this.speechMc.y += this.speed;
                  this.getAbleMove();
               }
               else if(this.wallTiles[this.pBps][this.pLps] == 1 && this.wallTiles[this.pBms2][this.pLps] == 0)
               {
                  this.player.y -= this.speed;
                  this.speechMc.y -= this.speed;
                  this.getAbleMove();
               }
            }
         }
         if(this.wonLevel && this.inMainGame)
         {
            if(this.getPlayerLocation() == "top")
            {
               while(this.getPlayerLocation() == "top")
               {
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.y + 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.y + 1;
                  _loc6_.y = _loc7_;
               }
               _loc6_ = this.player;
               _loc7_ = _loc6_.y - 1;
               _loc6_.y = _loc7_;
               _loc6_ = this.speechMc;
               _loc7_ = _loc6_.y - 1;
               _loc6_.y = _loc7_;
            }
            if(this.getPlayerLocation() == "bottom")
            {
               while(this.getPlayerLocation() == "bottom")
               {
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.y - 1;
                  _loc6_.y = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.y - 1;
                  _loc6_.y = _loc7_;
               }
               _loc6_ = this.player;
               _loc7_ = _loc6_.y + 1;
               _loc6_.y = _loc7_;
               _loc6_ = this.speechMc;
               _loc7_ = _loc6_.y + 1;
               _loc6_.y = _loc7_;
            }
            if(this.getPlayerLocation() == "right")
            {
               while(this.getPlayerLocation() == "right")
               {
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.x - 1;
                  _loc6_.x = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.x - 1;
                  _loc6_.x = _loc7_;
               }
               _loc6_ = this.player;
               _loc7_ = _loc6_.x + 1;
               _loc6_.x = _loc7_;
               _loc6_ = this.speechMc;
               _loc7_ = _loc6_.x + 1;
               _loc6_.x = _loc7_;
            }
            if(this.getPlayerLocation() == "left")
            {
               while(this.getPlayerLocation() == "left")
               {
                  _loc6_ = this.player;
                  _loc7_ = _loc6_.x + 1;
                  _loc6_.x = _loc7_;
                  _loc6_ = this.speechMc;
                  _loc7_ = _loc6_.x + 1;
                  _loc6_.x = _loc7_;
               }
               _loc6_ = this.player;
               _loc7_ = _loc6_.x - 1;
               _loc6_.x = _loc7_;
               _loc6_ = this.speechMc;
               _loc7_ = _loc6_.x - 1;
               _loc6_.x = _loc7_;
            }
         }
      }
      
      public function flipSpeech_reset() : void
      {
         this.speechMc.scaleX = 1;
         this.speechMc.scaleY = 1;
         this.speechMc.speechBubble.textMc.scaleX = 1;
         this.speechMc.speechBubble.textMc.scaleY = 1;
         this.speechMc.speechBubbleShadow.x = this.speechShadow;
         this.speechMc.speechBubbleShadow.y = this.speechShadow;
      }
      
      public function flipSpeech() : void
      {
         if(this.speechMc.hitTestObject(this.g.speechBorder_right))
         {
            this.speechMc.scaleX = -1;
         }
         else if(this.speechMc.hitTestObject(this.g.speechBorder_left))
         {
            this.speechMc.scaleX = 1;
         }
         if(this.speechMc.hitTestObject(this.g.speechBorder_top))
         {
            this.speechMc.scaleY = -1;
         }
         else if(this.speechMc.hitTestObject(this.g.speechBorder_bottom))
         {
            this.speechMc.scaleY = 1;
         }
         if(this.speechMc.scaleX == 1)
         {
            this.speechMc.speechBubble.textMc.scaleX = 1;
            this.speechMc.speechBubbleShadow.x = this.speechShadow;
         }
         else if(this.speechMc.scaleX == -1)
         {
            this.speechMc.speechBubble.textMc.scaleX = -1;
            this.speechMc.speechBubbleShadow.x = this.speechShadow * -1;
         }
         if(this.speechMc.scaleY == 1)
         {
            this.speechMc.speechBubble.textMc.scaleY = 1;
            this.speechMc.speechBubbleShadow.y = this.speechShadow;
         }
         else if(this.speechMc.scaleY == -1)
         {
            this.speechMc.speechBubble.textMc.scaleY = -1;
            this.speechMc.speechBubbleShadow.y = this.speechShadow * -1;
         }
      }
      
      public function menuHotkeys() : void
      {
         if((this.keyboard[27] || this.keyboard[77] || this.keyboard[80]) && this.menuHotkeyDelay <= 0)
         {
            if(this.gamePaused)
            {
               this.gameUnpause();
               this.playSfx(this.sfx_select);
               this.menuHotkeyDelay = this.menuHotkeyDelay_total;
            }
            else
            {
               this.gamePause();
               this.playSfx(this.sfx_select);
               this.menuHotkeyDelay = this.menuHotkeyDelay_total;
            }
         }
         else if(!(this.keyboard[27] || this.keyboard[77] || this.keyboard[80]))
         {
            this.menuHotkeyDelay = 0;
         }
         if(this.menuHotkeyDelay > 0)
         {
            var _loc1_:con_7 = this;
            var _loc2_:Number = _loc1_.menuHotkeyDelay - 1;
            _loc1_.menuHotkeyDelay = _loc2_;
         }
      }
      
      public function advanceTips() : void
      {
         var progressTip:Boolean = false;
         if(this.tasMode == "write")
         {
            progressTip = Boolean(this.keyboard[Keyboard.SPACE]);
         }
         else if(this.tasMode == "read")
         {
            progressTip = this.inputIn("S",this.tasDataObject.data.scenes[this.scene].frames[this.currentSceneFrame].inputTexts);
         }
         if(this.level == 1)
         {
            if(this.curTip == "1a")
            {
               if(progressTip && this.g.tip && this.skipTipDelay <= 0)
               {
                  this.curTip = "1b";
                  this.skipTipDelay = this.skipTipDelay_total;
                  this.g.tip.playGameButton.removeEventListener(MouseEvent.CLICK,this.buttonClick);
                  this.g.tip.playGameButton.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover);
                  this.g.tip.playGameButton.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave);
                  this.g.tip.gotoAndStop(2);
                  this.playSfx(this.sfx_select);
                  this.g.tip.playGameButton.buttonMode = true;
                  this.g.tip.playGameButton.gotoAndStop(1);
                  this.g.tip.playGameButton.addEventListener(MouseEvent.CLICK,this.buttonClick);
                  this.g.tip.playGameButton.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover);
                  this.g.tip.playGameButton.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave);
                  this.goToNextScene("doubleTip");
               }
               else if(!progressTip)
               {
                  this.skipTipDelay = 0;
               }
            }
            else if(this.curTip == "1b")
            {
               if(progressTip && this.g.tip && this.skipTipDelay <= 0)
               {
                  this.curTip = null;
                  this.startLevel();
               }
               else if(!progressTip)
               {
                  this.skipTipDelay = 0;
               }
            }
            if(this.skipTipDelay > 0)
            {
               var _loc2_:con_7 = this;
               var _loc3_:Number = _loc2_.skipTipDelay - 1;
               _loc2_.skipTipDelay = _loc3_;
            }
         }
         else if(progressTip && this.g.tip)
         {
            this.startLevel();
         }
      }
      
      public function initMenu() : void
      {
         this.initMap();
         this.bars.returnToGameButton.buttonMode = true;
         this.bars.returnToGameButton.gotoAndStop(1);
         this.bars.returnToGameButton.addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
         this.bars.returnToGameButton.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
         this.bars.returnToGameButton.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
         if(this.restrictMenu)
         {
            this.bars.returnToMainMenuButton.gotoAndStop(2);
         }
         else
         {
            this.bars.returnToMainMenuButton.buttonMode = true;
            this.bars.returnToMainMenuButton.gotoAndStop(1);
            this.bars.returnToMainMenuButton.addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
            this.bars.returnToMainMenuButton.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
            this.bars.returnToMainMenuButton.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
         }
         this.bars.toggleAutoSavingButton.buttonMode = true;
         this.bars.toggleAutoSavingButton.addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
         this.bars.toggleAutoSavingButton.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
         this.bars.toggleAutoSavingButton.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
         if(this.autoSavingOn)
         {
            this.bars.toggleAutoSavingButton.gotoAndStop(1);
         }
         else
         {
            this.bars.toggleAutoSavingButton.gotoAndStop(3);
         }
         this.bars.muteAllSoundsButton.buttonMode = true;
         this.bars.muteAllSoundsButton.addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
         this.bars.muteAllSoundsButton.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
         this.bars.muteAllSoundsButton.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
         if(this.mute_sfx && this.mute_music)
         {
            this.bars.muteAllSoundsButton.gotoAndStop(3);
         }
         else
         {
            this.bars.muteAllSoundsButton.gotoAndStop(1);
         }
         this.bars.muteMusicButton.buttonMode = true;
         this.bars.muteMusicButton.addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
         this.bars.muteMusicButton.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
         this.bars.muteMusicButton.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
         if(this.mute_music)
         {
            this.bars.muteMusicButton.gotoAndStop(3);
         }
         else
         {
            this.bars.muteMusicButton.gotoAndStop(1);
         }
         this.bars.muteSfxButton.buttonMode = true;
         this.bars.muteSfxButton.addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
         this.bars.muteSfxButton.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
         this.bars.muteSfxButton.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
         if(this.mute_sfx)
         {
            this.bars.muteSfxButton.gotoAndStop(3);
         }
         else
         {
            this.bars.muteSfxButton.gotoAndStop(1);
         }
         this.bars.toggleGraphicsQualityButton.buttonMode = true;
         this.bars.toggleGraphicsQualityButton.addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
         this.bars.toggleGraphicsQualityButton.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
         this.bars.toggleGraphicsQualityButton.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
         if(this.curQuality == "high")
         {
            this.bars.toggleGraphicsQualityButton.gotoAndStop(1);
         }
         else
         {
            this.bars.toggleGraphicsQualityButton.gotoAndStop(3);
         }
         if(!this.restrictMenu)
         {
            this.bars.toggleSpeechBubblesButton.buttonMode = true;
            this.bars.toggleSpeechBubblesButton.addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
            this.bars.toggleSpeechBubblesButton.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
            this.bars.toggleSpeechBubblesButton.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
         }
         if(this.speechBubblesOn)
         {
            this.bars.toggleSpeechBubblesButton.gotoAndStop(1 + Number(this.restrictMenu));
         }
         else
         {
            this.bars.toggleSpeechBubblesButton.gotoAndStop(3 + Number(this.restrictMenu));
         }
         this.bars.toggleMotionTrailsButton.buttonMode = true;
         this.bars.toggleMotionTrailsButton.addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
         this.bars.toggleMotionTrailsButton.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
         this.bars.toggleMotionTrailsButton.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
         if(this.motionTrailsOn)
         {
            this.bars.toggleMotionTrailsButton.gotoAndStop(1);
         }
         else
         {
            this.bars.toggleMotionTrailsButton.gotoAndStop(3);
         }
         if(this.restrictMenu)
         {
            this.bars.changePlayerColorButton.gotoAndStop(2);
         }
         else
         {
            this.bars.changePlayerColorButton.buttonMode = true;
            this.bars.changePlayerColorButton.gotoAndStop(1);
            this.bars.changePlayerColorButton.addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
            this.bars.changePlayerColorButton.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
            this.bars.changePlayerColorButton.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
         }
         this.bars.highscoresButton.buttonMode = true;
         this.bars.highscoresButton.gotoAndStop(1);
         this.bars.highscoresButton.addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
         this.bars.highscoresButton.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
         this.bars.highscoresButton.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
         this.bars.playMoreGamesButton.buttonMode = true;
         this.bars.playMoreGamesButton.gotoAndStop(1);
         this.bars.playMoreGamesButton.addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
         this.bars.playMoreGamesButton.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
         this.bars.playMoreGamesButton.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
         this.bars.snubbyLandMenuButton.buttonMode = true;
         this.bars.snubbyLandMenuButton.gotoAndStop(1);
         this.bars.snubbyLandMenuButton.addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
         this.bars.snubbyLandMenuButton.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
         this.bars.snubbyLandMenuButton.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
         this.bars.snaykButton.buttonMode = true;
         this.bars.snaykButton.gotoAndStop(1);
         this.bars.snaykButton.addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
         this.bars.snaykButton.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
         this.bars.snaykButton.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
         this.bars.colorChoices.color1.colorMc.gotoAndStop(1);
         if(this.restrictMenu)
         {
            if(this.playerColor == 1)
            {
               this.bars.colorChoices.color1.selectMc.gotoAndStop(2);
            }
            var i:* = 2;
            while(i <= 6)
            {
               if(this.mapPaint[i - 1][2])
               {
                  this.bars.colorChoices["color" + i].colorMc.gotoAndStop(i);
                  if(this.playerColor == i)
                  {
                     this.bars.colorChoices["color" + i].selectMc.gotoAndStop(2);
                  }
               }
               else
               {
                  this.bars.colorChoices["color" + i].colorMc.gotoAndStop("hidden");
               }
               i++;
            }
         }
         else
         {
            if(this.playerColor == 1)
            {
               this.bars.colorChoices.color1.selectMc.gotoAndStop(2);
            }
            else
            {
               this.bars.colorChoices.color1.buttonMode = true;
               this.bars.colorChoices.color1.addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices.color1.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices.color1.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            }
            if(this.mapPaint[1][2])
            {
               this.bars.colorChoices.color2.colorMc.gotoAndStop(2);
               if(this.playerColor == 2)
               {
                  this.bars.colorChoices.color2.selectMc.gotoAndStop(2);
               }
               else
               {
                  this.bars.colorChoices.color2.buttonMode = true;
                  this.bars.colorChoices.color2.addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
                  this.bars.colorChoices.color2.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
                  this.bars.colorChoices.color2.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
               }
            }
            else
            {
               this.bars.colorChoices.color2.colorMc.gotoAndStop("hidden");
            }
            if(this.mapPaint[2][2])
            {
               this.bars.colorChoices.color3.colorMc.gotoAndStop(3);
               if(this.playerColor == 3)
               {
                  this.bars.colorChoices.color3.selectMc.gotoAndStop(2);
               }
               else
               {
                  this.bars.colorChoices.color3.buttonMode = true;
                  this.bars.colorChoices.color3.addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
                  this.bars.colorChoices.color3.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
                  this.bars.colorChoices.color3.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
               }
            }
            else
            {
               this.bars.colorChoices.color3.colorMc.gotoAndStop("hidden");
            }
            if(this.mapPaint[3][2])
            {
               this.bars.colorChoices.color4.colorMc.gotoAndStop(4);
               if(this.playerColor == 4)
               {
                  this.bars.colorChoices.color4.selectMc.gotoAndStop(2);
               }
               else
               {
                  this.bars.colorChoices.color4.buttonMode = true;
                  this.bars.colorChoices.color4.addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
                  this.bars.colorChoices.color4.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
                  this.bars.colorChoices.color4.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
               }
            }
            else
            {
               this.bars.colorChoices.color4.colorMc.gotoAndStop("hidden");
            }
            if(this.mapPaint[4][2])
            {
               this.bars.colorChoices.color5.colorMc.gotoAndStop(5);
               if(this.playerColor == 5)
               {
                  this.bars.colorChoices.color5.selectMc.gotoAndStop(2);
               }
               else
               {
                  this.bars.colorChoices.color5.buttonMode = true;
                  this.bars.colorChoices.color5.addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
                  this.bars.colorChoices.color5.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
                  this.bars.colorChoices.color5.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
               }
            }
            else
            {
               this.bars.colorChoices.color5.colorMc.gotoAndStop("hidden");
            }
            if(this.mapPaint[5][2])
            {
               this.bars.colorChoices.color6.colorMc.gotoAndStop(6);
               if(this.playerColor == 6)
               {
                  this.bars.colorChoices.color6.selectMc.gotoAndStop(2);
               }
               else
               {
                  this.bars.colorChoices.color6.buttonMode = true;
                  this.bars.colorChoices.color6.addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
                  this.bars.colorChoices.color6.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
                  this.bars.colorChoices.color6.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
               }
            }
            else
            {
               this.bars.colorChoices.color6.colorMc.gotoAndStop("hidden");
            }
         }
      }
      
      public function buttonClick_menu(param1:MouseEvent) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Boolean = false;
         var _loc4_:Number = NaN;
         if(param1.currentTarget == this.bars.returnToGameButton)
         {
            this.gameUnpause();
            this.playSfx(this.sfx_select);
         }
         else if(param1.currentTarget == this.bars.returnToMainMenuButton)
         {
            this.goBackToMenu();
            this.playSfx(this.sfx_select);
         }
         else if(param1.currentTarget == this.bars.toggleAutoSavingButton)
         {
            if(this.autoSavingOn)
            {
               this.autoSavingOn = false;
               this.bars.toggleAutoSavingButton.gotoAndStop(4);
               this.saveDataObject.data.autoSavingOn = this.autoSavingOn;
               this.saveDataObject.flush();
            }
            else
            {
               this.autoSavingOn = true;
               this.bars.toggleAutoSavingButton.gotoAndStop(2);
               this.saveGame();
            }
            this.playSfx(this.sfx_select);
         }
         else if(param1.currentTarget == this.bars.muteAllSoundsButton)
         {
            if(!this.mute_sfx || !this.mute_music)
            {
               this.bars.muteAllSoundsButton.gotoAndStop(4);
               this.mute_sfx = true;
               this.mute_music = true;
               this.bars.muteMusicButton.gotoAndStop(3);
               this.bars.muteSfxButton.gotoAndStop(3);
               this.stopMusic();
            }
            else
            {
               this.bars.muteAllSoundsButton.gotoAndStop(2);
               this.mute_sfx = false;
               this.mute_music = false;
               this.bars.muteMusicButton.gotoAndStop(1);
               this.bars.muteSfxButton.gotoAndStop(1);
               this.playMusic();
            }
            this.playSfx(this.sfx_select);
         }
         else if(param1.currentTarget == this.bars.muteMusicButton)
         {
            if(this.mute_music)
            {
               this.mute_music = false;
               this.bars.muteMusicButton.gotoAndStop(2);
               this.bars.muteAllSoundsButton.gotoAndStop(1);
               this.playMusic();
            }
            else
            {
               this.mute_music = true;
               this.bars.muteMusicButton.gotoAndStop(4);
               this.stopMusic();
               if(this.mute_sfx)
               {
                  this.bars.muteAllSoundsButton.gotoAndStop(3);
               }
            }
            this.playSfx(this.sfx_select);
         }
         else if(param1.currentTarget == this.bars.muteSfxButton)
         {
            if(this.mute_sfx)
            {
               this.mute_sfx = false;
               this.bars.muteSfxButton.gotoAndStop(2);
               this.bars.muteAllSoundsButton.gotoAndStop(1);
            }
            else
            {
               this.mute_sfx = true;
               this.bars.muteSfxButton.gotoAndStop(4);
               if(this.mute_music)
               {
                  this.bars.muteAllSoundsButton.gotoAndStop(3);
               }
            }
            this.playSfx(this.sfx_select);
         }
         else if(param1.currentTarget == this.bars.toggleGraphicsQualityButton)
         {
            if(this.curQuality == "high")
            {
               this.curQuality = "low";
               stage.quality = StageQuality.LOW;
               this.bars.toggleGraphicsQualityButton.gotoAndStop(4);
            }
            else
            {
               this.curQuality = "high";
               stage.quality = StageQuality.HIGH;
               this.bars.toggleGraphicsQualityButton.gotoAndStop(2);
            }
            this.playSfx(this.sfx_select);
         }
         else if(param1.currentTarget == this.bars.toggleSpeechBubblesButton)
         {
            if(this.speechBubblesOn)
            {
               this.speechBubblesOn = false;
               this.bars.toggleSpeechBubblesButton.gotoAndStop(4);
               this.hideSpeech();
            }
            else
            {
               this.speechBubblesOn = true;
               this.bars.toggleSpeechBubblesButton.gotoAndStop(2);
               this.unhideSpeech();
            }
            this.playSfx(this.sfx_select);
         }
         else if(param1.currentTarget == this.bars.toggleMotionTrailsButton)
         {
            if(this.motionTrailsOn)
            {
               this.motionTrailsOn = false;
               this.bars.toggleMotionTrailsButton.gotoAndStop(4);
               this.hideMotionTrails();
            }
            else
            {
               this.motionTrailsOn = true;
               this.bars.toggleMotionTrailsButton.gotoAndStop(2);
               this.showMotionTrails();
            }
            this.playSfx(this.sfx_select);
         }
         else if(param1.currentTarget == this.bars.changePlayerColorButton)
         {
            _loc3_ = false;
            _loc4_ = this.playerColor + 1;
            while(_loc4_ < 7)
            {
               if(this.playerColor != _loc4_ && this.mapPaint[_loc4_ - 1][2] && !_loc3_)
               {
                  _loc3_ = true;
                  this.bars.colorChoices["color" + this.playerColor].selectMc.gotoAndStop(1);
                  this.bars.colorChoices["color" + this.playerColor].buttonMode = true;
                  this.bars.colorChoices["color" + this.playerColor].addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
                  this.bars.colorChoices["color" + this.playerColor].addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
                  this.bars.colorChoices["color" + this.playerColor].addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
                  this.playerColor = _loc4_;
                  this.bars.colorChoices["color" + this.playerColor].selectMc.gotoAndStop(2);
                  this.bars.colorChoices["color" + this.playerColor].buttonMode = false;
                  this.bars.colorChoices["color" + this.playerColor].removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
                  this.bars.colorChoices["color" + this.playerColor].removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
                  this.bars.colorChoices["color" + this.playerColor].removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
                  break;
               }
               _loc4_++;
            }
            if(!_loc3_ && this.playerColor != 1)
            {
               this.bars.colorChoices["color" + this.playerColor].selectMc.gotoAndStop(1);
               this.bars.colorChoices["color" + this.playerColor].buttonMode = true;
               this.bars.colorChoices["color" + this.playerColor].addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices["color" + this.playerColor].addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices["color" + this.playerColor].addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
               this.playerColor = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(1))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
               this.bars.colorChoices.color1.selectMc.gotoAndStop(2);
               this.bars.colorChoices.color1.buttonMode = false;
               this.bars.colorChoices.color1.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices.color1.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices.color1.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            }
            if(this.inMainGame)
            {
               this.player.gotoAndStop(this.playerColor);
               this.player2.gotoAndStop(this.playerColor);
               this.player3.gotoAndStop(this.playerColor);
               this.player4.gotoAndStop(this.playerColor);
               if(this.playerColor == 6)
               {
                  _loc2_ = Math.floor(Math.random() * this.player.rainbow.totalFrames + 1);
                  this.player.rainbow.gotoAndStop(_loc2_);
                  this.player2.rainbow.gotoAndStop(_loc2_);
                  this.player3.rainbow.gotoAndStop(_loc2_);
                  this.player4.rainbow.gotoAndStop(_loc2_);
               }
            }
            else if(this.g.tip)
            {
               this.g.tip.square.gotoAndStop(this.playerColor);
               if(this.playerColor == 6)
               {
                  this.g.tip.square.rainbow.gotoAndStop(Math.floor(Math.random() * this.g.tip.square.rainbow.totalFrames + 1));
               }
            }
            this.playSfx(this.sfx_select);
         }
         else if(param1.currentTarget == this.bars.colorChoices.color1)
         {
            if(this.playerColor != 1)
            {
               this.bars.colorChoices["color" + this.playerColor].selectMc.gotoAndStop(1);
               this.bars.colorChoices["color" + this.playerColor].buttonMode = true;
               this.bars.colorChoices["color" + this.playerColor].addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices["color" + this.playerColor].addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices["color" + this.playerColor].addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
               this.playerColor = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(1))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
               this.bars.colorChoices.color1.selectMc.gotoAndStop(2);
               this.bars.colorChoices.color1.buttonMode = false;
               this.bars.colorChoices.color1.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices.color1.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices.color1.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
               if(this.inMainGame)
               {
                  this.player.gotoAndStop(this.playerColor);
                  this.player2.gotoAndStop(this.playerColor);
                  this.player3.gotoAndStop(this.playerColor);
                  this.player4.gotoAndStop(this.playerColor);
               }
               else if(this.g.tip)
               {
                  this.g.tip.square.gotoAndStop(this.playerColor);
               }
               this.playSfx(this.sfx_select);
            }
         }
         else if(param1.currentTarget == this.bars.colorChoices.color2)
         {
            if(this.playerColor != 2)
            {
               this.bars.colorChoices["color" + this.playerColor].selectMc.gotoAndStop(1);
               this.bars.colorChoices["color" + this.playerColor].buttonMode = true;
               this.bars.colorChoices["color" + this.playerColor].addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices["color" + this.playerColor].addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices["color" + this.playerColor].addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
               this.playerColor = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(2))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
               this.bars.colorChoices.color2.selectMc.gotoAndStop(2);
               this.bars.colorChoices.color2.buttonMode = false;
               this.bars.colorChoices.color2.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices.color2.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices.color2.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
               if(this.inMainGame)
               {
                  this.player.gotoAndStop(this.playerColor);
                  this.player2.gotoAndStop(this.playerColor);
                  this.player3.gotoAndStop(this.playerColor);
                  this.player4.gotoAndStop(this.playerColor);
               }
               else if(this.g.tip)
               {
                  this.g.tip.square.gotoAndStop(this.playerColor);
               }
               this.playSfx(this.sfx_select);
            }
         }
         else if(param1.currentTarget == this.bars.colorChoices.color3)
         {
            if(this.playerColor != 3)
            {
               this.bars.colorChoices["color" + this.playerColor].selectMc.gotoAndStop(1);
               this.bars.colorChoices["color" + this.playerColor].buttonMode = true;
               this.bars.colorChoices["color" + this.playerColor].addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices["color" + this.playerColor].addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices["color" + this.playerColor].addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
               this.playerColor = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(3))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
               this.bars.colorChoices.color3.selectMc.gotoAndStop(2);
               this.bars.colorChoices.color3.buttonMode = false;
               this.bars.colorChoices.color3.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices.color3.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices.color3.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
               if(this.inMainGame)
               {
                  this.player.gotoAndStop(this.playerColor);
                  this.player2.gotoAndStop(this.playerColor);
                  this.player3.gotoAndStop(this.playerColor);
                  this.player4.gotoAndStop(this.playerColor);
               }
               else if(this.g.tip)
               {
                  this.g.tip.square.gotoAndStop(this.playerColor);
               }
               this.playSfx(this.sfx_select);
            }
         }
         else if(param1.currentTarget == this.bars.colorChoices.color4)
         {
            if(this.playerColor != 4)
            {
               this.bars.colorChoices["color" + this.playerColor].selectMc.gotoAndStop(1);
               this.bars.colorChoices["color" + this.playerColor].buttonMode = true;
               this.bars.colorChoices["color" + this.playerColor].addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices["color" + this.playerColor].addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices["color" + this.playerColor].addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
               this.playerColor = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(4))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
               this.bars.colorChoices.color4.selectMc.gotoAndStop(2);
               this.bars.colorChoices.color4.buttonMode = false;
               this.bars.colorChoices.color4.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices.color4.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices.color4.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
               if(this.inMainGame)
               {
                  this.player.gotoAndStop(this.playerColor);
                  this.player2.gotoAndStop(this.playerColor);
                  this.player3.gotoAndStop(this.playerColor);
                  this.player4.gotoAndStop(this.playerColor);
               }
               else if(this.g.tip)
               {
                  this.g.tip.square.gotoAndStop(this.playerColor);
               }
               this.playSfx(this.sfx_select);
            }
         }
         else if(param1.currentTarget == this.bars.colorChoices.color5)
         {
            if(this.playerColor != 5)
            {
               this.bars.colorChoices["color" + this.playerColor].selectMc.gotoAndStop(1);
               this.bars.colorChoices["color" + this.playerColor].buttonMode = true;
               this.bars.colorChoices["color" + this.playerColor].addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices["color" + this.playerColor].addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices["color" + this.playerColor].addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
               this.playerColor = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(5))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
               this.bars.colorChoices.color5.selectMc.gotoAndStop(2);
               this.bars.colorChoices.color5.buttonMode = false;
               this.bars.colorChoices.color5.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices.color5.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices.color5.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
               if(this.inMainGame)
               {
                  this.player.gotoAndStop(this.playerColor);
                  this.player2.gotoAndStop(this.playerColor);
                  this.player3.gotoAndStop(this.playerColor);
                  this.player4.gotoAndStop(this.playerColor);
               }
               else if(this.g.tip)
               {
                  this.g.tip.square.gotoAndStop(this.playerColor);
               }
               this.playSfx(this.sfx_select);
            }
         }
         else if(param1.currentTarget == this.bars.colorChoices.color6)
         {
            if(this.playerColor != 6)
            {
               this.bars.colorChoices["color" + this.playerColor].selectMc.gotoAndStop(1);
               this.bars.colorChoices["color" + this.playerColor].buttonMode = true;
               this.bars.colorChoices["color" + this.playerColor].addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices["color" + this.playerColor].addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices["color" + this.playerColor].addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
               this.playerColor = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(6))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
               this.bars.colorChoices.color6.selectMc.gotoAndStop(2);
               this.bars.colorChoices.color6.buttonMode = false;
               this.bars.colorChoices.color6.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices.color6.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices.color6.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
               if(this.inMainGame)
               {
                  this.player.gotoAndStop(this.playerColor);
                  this.player2.gotoAndStop(this.playerColor);
                  this.player3.gotoAndStop(this.playerColor);
                  this.player4.gotoAndStop(this.playerColor);
                  _loc2_ = Math.floor(Math.random() * this.player.rainbow.totalFrames + 1);
                  this.player.rainbow.gotoAndStop(_loc2_);
                  this.player2.rainbow.gotoAndStop(_loc2_);
                  this.player3.rainbow.gotoAndStop(_loc2_);
                  this.player4.rainbow.gotoAndStop(_loc2_);
               }
               else if(this.g.tip)
               {
                  this.g.tip.square.gotoAndStop(this.playerColor);
                  this.g.tip.square.rainbow.gotoAndStop(Math.floor(Math.random() * this.g.tip.square.rainbow.totalFrames + 1));
               }
               this.playSfx(this.sfx_select);
            }
         }
         else if(param1.currentTarget == this.bars.highscoresButton)
         {
            this.playSfx(this.sfx_select);
            this.goUrl(this.url_highscores);
         }
         else if(param1.currentTarget == this.bars.playMoreGamesButton)
         {
            this.playSfx(this.sfx_select);
            this.goUrl(this.url_sponsor);
         }
         else if(param1.currentTarget == this.bars.snubbyLandMenuButton)
         {
            this.playSfx(this.sfx_select);
            this.goUrl(this.url_snubbyLand);
         }
         else if(param1.currentTarget == this.bars.snaykButton)
         {
            this.playSfx(this.sfx_select);
            this.goUrl(this.url_music);
         }
      }
      
      public function buttonHover_menu(param1:MouseEvent) : void
      {
         if(param1.currentTarget == this.bars.returnToGameButton)
         {
            this.bars.returnToGameButton.gotoAndStop(2);
         }
         else if(param1.currentTarget == this.bars.returnToMainMenuButton)
         {
            this.bars.returnToMainMenuButton.gotoAndStop(2);
         }
         else if(param1.currentTarget == this.bars.toggleAutoSavingButton)
         {
            if(this.bars.toggleAutoSavingButton.currentFrame == 1)
            {
               this.bars.toggleAutoSavingButton.gotoAndStop(2);
            }
            else if(this.bars.toggleAutoSavingButton.currentFrame == 3)
            {
               this.bars.toggleAutoSavingButton.gotoAndStop(4);
            }
         }
         else if(param1.currentTarget == this.bars.muteAllSoundsButton)
         {
            if(this.bars.muteAllSoundsButton.currentFrame == 1)
            {
               this.bars.muteAllSoundsButton.gotoAndStop(2);
            }
            else if(this.bars.muteAllSoundsButton.currentFrame == 3)
            {
               this.bars.muteAllSoundsButton.gotoAndStop(4);
            }
         }
         else if(param1.currentTarget == this.bars.muteMusicButton)
         {
            if(this.bars.muteMusicButton.currentFrame == 1)
            {
               this.bars.muteMusicButton.gotoAndStop(2);
            }
            else if(this.bars.muteMusicButton.currentFrame == 3)
            {
               this.bars.muteMusicButton.gotoAndStop(4);
            }
         }
         else if(param1.currentTarget == this.bars.muteSfxButton)
         {
            if(this.bars.muteSfxButton.currentFrame == 1)
            {
               this.bars.muteSfxButton.gotoAndStop(2);
            }
            else if(this.bars.muteSfxButton.currentFrame == 3)
            {
               this.bars.muteSfxButton.gotoAndStop(4);
            }
         }
         else if(param1.currentTarget == this.bars.toggleGraphicsQualityButton)
         {
            if(this.bars.toggleGraphicsQualityButton.currentFrame == 1)
            {
               this.bars.toggleGraphicsQualityButton.gotoAndStop(2);
            }
            else if(this.bars.toggleGraphicsQualityButton.currentFrame == 3)
            {
               this.bars.toggleGraphicsQualityButton.gotoAndStop(4);
            }
         }
         else if(param1.currentTarget == this.bars.toggleSpeechBubblesButton)
         {
            if(this.bars.toggleSpeechBubblesButton.currentFrame == 1)
            {
               this.bars.toggleSpeechBubblesButton.gotoAndStop(2);
            }
            else if(this.bars.toggleSpeechBubblesButton.currentFrame == 3)
            {
               this.bars.toggleSpeechBubblesButton.gotoAndStop(4);
            }
         }
         else if(param1.currentTarget == this.bars.toggleMotionTrailsButton)
         {
            if(this.bars.toggleMotionTrailsButton.currentFrame == 1)
            {
               this.bars.toggleMotionTrailsButton.gotoAndStop(2);
            }
            else if(this.bars.toggleMotionTrailsButton.currentFrame == 3)
            {
               this.bars.toggleMotionTrailsButton.gotoAndStop(4);
            }
         }
         else if(param1.currentTarget == this.bars.changePlayerColorButton)
         {
            this.bars.changePlayerColorButton.gotoAndStop(2);
         }
         else if(param1.currentTarget == this.bars.highscoresButton)
         {
            this.bars.highscoresButton.gotoAndStop(2);
         }
         else if(param1.currentTarget == this.bars.playMoreGamesButton)
         {
            this.bars.playMoreGamesButton.gotoAndStop(2);
         }
         else if(param1.currentTarget == this.bars.snubbyLandMenuButton)
         {
            this.bars.snubbyLandMenuButton.gotoAndStop(2);
         }
         else if(param1.currentTarget == this.bars.snaykButton)
         {
            this.bars.snaykButton.gotoAndStop(2);
         }
      }
      
      public function buttonLeave_menu(param1:MouseEvent) : void
      {
         if(param1.currentTarget == this.bars.returnToGameButton)
         {
            this.bars.returnToGameButton.gotoAndStop(1);
         }
         else if(param1.currentTarget == this.bars.returnToMainMenuButton)
         {
            this.bars.returnToMainMenuButton.gotoAndStop(1);
         }
         else if(param1.currentTarget == this.bars.toggleAutoSavingButton)
         {
            if(this.bars.toggleAutoSavingButton.currentFrame == 2)
            {
               this.bars.toggleAutoSavingButton.gotoAndStop(1);
            }
            else if(this.bars.toggleAutoSavingButton.currentFrame == 4)
            {
               this.bars.toggleAutoSavingButton.gotoAndStop(3);
            }
         }
         else if(param1.currentTarget == this.bars.muteAllSoundsButton)
         {
            if(this.bars.muteAllSoundsButton.currentFrame == 2)
            {
               this.bars.muteAllSoundsButton.gotoAndStop(1);
            }
            else if(this.bars.muteAllSoundsButton.currentFrame == 4)
            {
               this.bars.muteAllSoundsButton.gotoAndStop(3);
            }
         }
         else if(param1.currentTarget == this.bars.muteMusicButton)
         {
            if(this.bars.muteMusicButton.currentFrame == 2)
            {
               this.bars.muteMusicButton.gotoAndStop(1);
            }
            else if(this.bars.muteMusicButton.currentFrame == 4)
            {
               this.bars.muteMusicButton.gotoAndStop(3);
            }
         }
         else if(param1.currentTarget == this.bars.muteSfxButton)
         {
            if(this.bars.muteSfxButton.currentFrame == 2)
            {
               this.bars.muteSfxButton.gotoAndStop(1);
            }
            else if(this.bars.muteSfxButton.currentFrame == 4)
            {
               this.bars.muteSfxButton.gotoAndStop(3);
            }
         }
         else if(param1.currentTarget == this.bars.toggleGraphicsQualityButton)
         {
            if(this.bars.toggleGraphicsQualityButton.currentFrame == 2)
            {
               this.bars.toggleGraphicsQualityButton.gotoAndStop(1);
            }
            else if(this.bars.toggleGraphicsQualityButton.currentFrame == 4)
            {
               this.bars.toggleGraphicsQualityButton.gotoAndStop(3);
            }
         }
         else if(param1.currentTarget == this.bars.toggleSpeechBubblesButton)
         {
            if(this.bars.toggleSpeechBubblesButton.currentFrame == 2)
            {
               this.bars.toggleSpeechBubblesButton.gotoAndStop(1);
            }
            else if(this.bars.toggleSpeechBubblesButton.currentFrame == 4)
            {
               this.bars.toggleSpeechBubblesButton.gotoAndStop(3);
            }
         }
         else if(param1.currentTarget == this.bars.toggleMotionTrailsButton)
         {
            if(this.bars.toggleMotionTrailsButton.currentFrame == 2)
            {
               this.bars.toggleMotionTrailsButton.gotoAndStop(1);
            }
            else if(this.bars.toggleMotionTrailsButton.currentFrame == 4)
            {
               this.bars.toggleMotionTrailsButton.gotoAndStop(3);
            }
         }
         else if(param1.currentTarget == this.bars.changePlayerColorButton)
         {
            this.bars.changePlayerColorButton.gotoAndStop(1);
         }
         else if(param1.currentTarget == this.bars.highscoresButton)
         {
            this.bars.highscoresButton.gotoAndStop(1);
         }
         else if(param1.currentTarget == this.bars.playMoreGamesButton)
         {
            this.bars.playMoreGamesButton.gotoAndStop(1);
         }
         else if(param1.currentTarget == this.bars.snubbyLandMenuButton)
         {
            this.bars.snubbyLandMenuButton.gotoAndStop(1);
         }
         else if(param1.currentTarget == this.bars.snaykButton)
         {
            this.bars.snaykButton.gotoAndStop(1);
         }
      }
      
      public function removeMenu() : void
      {
         if(this.nameToSend == "placeholder123" && this.scoreToSend == 1234567)
         {
            this.bars.returnToGameButton.buttonMode = false;
            this.bars.returnToGameButton.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
            this.bars.returnToGameButton.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
            this.bars.returnToGameButton.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            this.bars.returnToMainMenuButton.buttonMode = false;
            this.bars.returnToMainMenuButton.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
            this.bars.returnToMainMenuButton.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
            this.bars.returnToMainMenuButton.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            this.bars.toggleAutoSavingButton.buttonMode = false;
            this.bars.toggleAutoSavingButton.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
            this.bars.toggleAutoSavingButton.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
            this.bars.toggleAutoSavingButton.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            this.bars.muteAllSoundsButton.buttonMode = false;
            this.bars.muteAllSoundsButton.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
            this.bars.muteAllSoundsButton.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
            this.bars.muteAllSoundsButton.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            this.bars.muteMusicButton.buttonMode = false;
            this.bars.muteMusicButton.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
            this.bars.muteMusicButton.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
            this.bars.muteMusicButton.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            this.bars.muteSfxButton.buttonMode = false;
            this.bars.muteSfxButton.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
            this.bars.muteSfxButton.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
            this.bars.muteSfxButton.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            this.bars.toggleGraphicsQualityButton.buttonMode = false;
            this.bars.toggleGraphicsQualityButton.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
            this.bars.toggleGraphicsQualityButton.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
            this.bars.toggleGraphicsQualityButton.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            this.bars.toggleSpeechBubblesButton.buttonMode = false;
            this.bars.toggleSpeechBubblesButton.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
            this.bars.toggleSpeechBubblesButton.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
            this.bars.toggleSpeechBubblesButton.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            this.bars.toggleMotionTrailsButton.buttonMode = false;
            this.bars.toggleMotionTrailsButton.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
            this.bars.toggleMotionTrailsButton.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
            this.bars.toggleMotionTrailsButton.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            this.bars.changePlayerColorButton.buttonMode = false;
            this.bars.changePlayerColorButton.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
            this.bars.changePlayerColorButton.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
            this.bars.changePlayerColorButton.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            this.bars.highscoresButton.buttonMode = false;
            this.bars.highscoresButton.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
            this.bars.highscoresButton.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
            this.bars.highscoresButton.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            this.bars.playMoreGamesButton.buttonMode = false;
            this.bars.playMoreGamesButton.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
            this.bars.playMoreGamesButton.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
            this.bars.playMoreGamesButton.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            this.bars.snubbyLandMenuButton.buttonMode = false;
            this.bars.snubbyLandMenuButton.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
            this.bars.snubbyLandMenuButton.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
            this.bars.snubbyLandMenuButton.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            this.bars.snaykButton.buttonMode = false;
            this.bars.snaykButton.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
            this.bars.snaykButton.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
            this.bars.snaykButton.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            if(this.playerColor != 1)
            {
               this.bars.colorChoices.color1.buttonMode = false;
               this.bars.colorChoices.color1.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices.color1.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices.color1.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            }
            if(this.mapPaint[1][2] && this.playerColor != 2)
            {
               this.bars.colorChoices.color2.buttonMode = false;
               this.bars.colorChoices.color2.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices.color2.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices.color2.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            }
            if(this.mapPaint[2][2] && this.playerColor != 3)
            {
               this.bars.colorChoices.color3.buttonMode = false;
               this.bars.colorChoices.color3.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices.color3.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices.color3.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            }
            if(this.mapPaint[3][2] && this.playerColor != 4)
            {
               this.bars.colorChoices.color4.buttonMode = false;
               this.bars.colorChoices.color4.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices.color4.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices.color4.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            }
            if(this.mapPaint[4][2] && this.playerColor != 5)
            {
               this.bars.colorChoices.color5.buttonMode = false;
               this.bars.colorChoices.color5.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices.color5.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices.color5.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            }
            if(this.mapPaint[5][2] && this.playerColor != 6)
            {
               this.bars.colorChoices.color6.buttonMode = false;
               this.bars.colorChoices.color6.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices.color6.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices.color6.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            }
         }
      }
      
      public function hideMotionTrails() : void
      {
         this.player2.alpha = 0;
         this.player3.alpha = 0;
         this.player4.alpha = 0;
         this.enemies2.visible = false;
         this.enemies3.visible = false;
         this.enemies4.visible = false;
         var _loc1_:Number = 0;
         while(_loc1_ < this.mapKeys[this.level].length)
         {
            if(this.walls["d" + _loc1_])
            {
               this.walls["d" + _loc1_].d1.gotoAndStop(2);
               this.walls["d" + _loc1_].d2.gotoAndStop(2);
               this.walls["d" + _loc1_].d3.gotoAndStop(2);
            }
            _loc1_++;
         }
         if(this.walls.gd)
         {
            this.walls.gd.d1.gotoAndStop(2);
            this.walls.gd.d2.gotoAndStop(2);
            this.walls.gd.d3.gotoAndStop(2);
         }
      }
      
      public function showMotionTrails() : void
      {
         if(!this.doorOpenCutOn && !this.doorOpenCutOn_gold)
         {
            this.player2.alpha = this.shadow1;
            this.player3.alpha = this.shadow2;
            this.player4.alpha = this.shadow3;
         }
         this.enemies2.visible = true;
         this.enemies3.visible = true;
         this.enemies4.visible = true;
         var _loc1_:Number = 0;
         while(_loc1_ < this.mapKeys[this.level].length)
         {
            if(this.walls["d" + _loc1_])
            {
               this.walls["d" + _loc1_].d1.gotoAndStop(1);
               this.walls["d" + _loc1_].d2.gotoAndStop(1);
               this.walls["d" + _loc1_].d3.gotoAndStop(1);
            }
            _loc1_++;
         }
         if(this.walls.gd)
         {
            this.walls.gd.d1.gotoAndStop(1);
            this.walls.gd.d2.gotoAndStop(1);
            this.walls.gd.d3.gotoAndStop(1);
         }
      }
      
      public function mapDiscovered(param1:String, param2:Number) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:Number = 0;
         while(_loc4_ < this.mapsDiscovered.length)
         {
            if(this.mapsDiscovered[_loc4_][0] == param1 && this.mapsDiscovered[_loc4_][1] == param2)
            {
               _loc3_ = true;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function addMapDiscovered(param1:String, param2:Number) : void
      {
         if(!this.mapDiscovered(param1,param2))
         {
            this.mapsDiscovered.push([param1,param2]);
         }
      }
      
      public function initMap() : void
      {
         var _loc1_:Number = NaN;
         this.bars.mapMc.gotoAndStop("l" + this.level);
         if(this.level == 0)
         {
            this.bars.mapMc.main["c" + this.curCheck_num].gotoAndStop(2);
         }
         else if(this.level == 6)
         {
            this.bars.mapMc.main["c" + this.curCheck_num].gotoAndStop(2);
         }
         else
         {
            if(this.mapDiscovered("A",1))
            {
               this.bars.mapMc.reveal_A1.alpha = 0;
            }
            if(this.mapDiscovered("A",2))
            {
               this.bars.mapMc.reveal_A2.alpha = 0;
            }
            if(this.mapDiscovered("A",3))
            {
               this.bars.mapMc.reveal_A3.alpha = 0;
            }
            if(this.mapDiscovered("A",4))
            {
               this.bars.mapMc.reveal_A4.alpha = 0;
            }
            if(this.mapDiscovered("A",5))
            {
               this.bars.mapMc.reveal_A5.alpha = 0;
            }
            if(this.mapDiscovered("B",1))
            {
               this.bars.mapMc.reveal_B1.alpha = 0;
            }
            if(this.mapDiscovered("B",2))
            {
               this.bars.mapMc.reveal_B2.alpha = 0;
            }
            if(this.mapDiscovered("B",3))
            {
               this.bars.mapMc.reveal_B3.alpha = 0;
            }
            if(this.mapDiscovered("B",4))
            {
               this.bars.mapMc.reveal_B4.alpha = 0;
            }
            if(this.mapDiscovered("B",5))
            {
               this.bars.mapMc.reveal_B5.alpha = 0;
            }
            if(this.mapDiscovered("C",1))
            {
               this.bars.mapMc.reveal_C1.alpha = 0;
            }
            if(this.mapDiscovered("C",2))
            {
               this.bars.mapMc.reveal_C2.alpha = 0;
            }
            if(this.mapDiscovered("C",3))
            {
               this.bars.mapMc.reveal_C3.alpha = 0;
            }
            if(this.mapDiscovered("C",4))
            {
               this.bars.mapMc.reveal_C4.alpha = 0;
            }
            if(this.mapDiscovered("C",5))
            {
               this.bars.mapMc.reveal_C5.alpha = 0;
            }
            if(this.mapDiscovered("D",1))
            {
               this.bars.mapMc.reveal_D1.alpha = 0;
            }
            if(this.mapDiscovered("D",2))
            {
               this.bars.mapMc.reveal_D2.alpha = 0;
            }
            if(this.mapDiscovered("D",3))
            {
               this.bars.mapMc.reveal_D3.alpha = 0;
            }
            if(this.mapDiscovered("D",4))
            {
               this.bars.mapMc.reveal_D4.alpha = 0;
            }
            if(this.mapDiscovered("D",5))
            {
               this.bars.mapMc.reveal_D5.alpha = 0;
            }
            if(this.mapDiscovered("E",1))
            {
               this.bars.mapMc.reveal_E1.alpha = 0;
            }
            if(this.mapDiscovered("E",2))
            {
               this.bars.mapMc.reveal_E2.alpha = 0;
            }
            if(this.mapDiscovered("E",3))
            {
               this.bars.mapMc.reveal_E3.alpha = 0;
            }
            if(this.mapDiscovered("E",4))
            {
               this.bars.mapMc.reveal_E4.alpha = 0;
            }
            if(this.mapDiscovered("E",5))
            {
               this.bars.mapMc.reveal_E5.alpha = 0;
            }
            _loc1_ = 1;
            while(_loc1_ < 6)
            {
               if(this.curCheck_mapCol == "A" && this.curCheck_mapRow == _loc1_)
               {
                  this.bars.mapMc["A" + _loc1_]["c" + this.curCheck_num].gotoAndStop(2);
               }
               else if(this.curCheck_mapCol == "B" && this.curCheck_mapRow == _loc1_)
               {
                  this.bars.mapMc["B" + _loc1_]["c" + this.curCheck_num].gotoAndStop(2);
               }
               else if(this.curCheck_mapCol == "C" && this.curCheck_mapRow == _loc1_)
               {
                  this.bars.mapMc["C" + _loc1_]["c" + this.curCheck_num].gotoAndStop(2);
               }
               else if(this.curCheck_mapCol == "D" && this.curCheck_mapRow == _loc1_)
               {
                  this.bars.mapMc["D" + _loc1_]["c" + this.curCheck_num].gotoAndStop(2);
               }
               else if(this.curCheck_mapCol == "E" && this.curCheck_mapRow == _loc1_)
               {
                  this.bars.mapMc["E" + _loc1_]["c" + this.curCheck_num].gotoAndStop(2);
               }
               _loc1_++;
            }
            this.bars.mapMc[this.levelStarts[this.level][0] + this.levelStarts[this.level][1]].c0.textMc.gotoAndStop(2);
            if(this.level == 5)
            {
               this.bars.mapMc[this.levelFinishes[this.level][4] + this.levelFinishes[this.level][5]]["c" + this.levelFinishes[this.level][6]].textMc.gotoAndStop(3);
            }
            else
            {
               this.bars.mapMc[this.levelFinishes[this.level][0] + this.levelFinishes[this.level][1]]["c" + this.levelFinishes[this.level][2]].textMc.gotoAndStop(3);
            }
            _loc1_ = 0;
            while(_loc1_ < this.mapKeys[this.level].length)
            {
               if(this.mapKeys[this.level][_loc1_][4])
               {
                  this.bars.mapMc[this.mapKeys[this.level][_loc1_][2] + this.mapKeys[this.level][_loc1_][3]]["d" + _loc1_].alpha = 0;
               }
               _loc1_++;
            }
            if(this.coins == this.levelCoins[this.level])
            {
               this.bars.mapMc[this.levelFinishes[this.level][0] + this.levelFinishes[this.level][1]].gd.alpha = 0;
            }
         }
      }
      
      public function goBackToMenu() : void
      {
         if(this.level != 0)
         {
            this.resetArrays();
            this.deaths = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(0))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
            this.level = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(0))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
            this.inMainGame = true;
            this.invincible = false;
            this.wonLevel = false;
            this.justGotItem = false;
            this.speechOn = false;
            this.delayedSpeechOn = false;
            this.justSwitchedMapWithCheck = false;
            this.doorOpenCutOn = false;
            this.doorOpenCutOn_gold = false;
            this.finalCutsceneOn = false;
            this.finalCutscene_timer = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(0))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
            this.finalCutscene_paused = false;
            this.wonGame = false;
            this.initMainMenu();
         }
         this.gameUnpause();
         this.gameStop();
      }
      
      public function initMainMenu() : void
      {
         this.g.gotoAndStop("l0");
         this.getGameElements();
         this.credits.gotoAndStop(1);
         this.credits.buttonMode = true;
         this.credits.shine.alpha = this.creditsAlpha;
         this.credits.addEventListener(MouseEvent.CLICK,this.buttonClick);
         this.credits.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover);
         this.credits.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave);
         this.focusOnGame();
         this.updateBars();
         this.setCurCheck(this.g.c0);
         this.writeEvent("checkpoint",0);
         this.playerAtCheck(false);
         this.initEnemiesStop();
         this.screenWipe();
         this.getWallTiles();
         this.showSpeech(this.getMapSpeech());
         this.gameStop();
      }
      
      public function resetArrays() : void
      {
         this.mapCoins = null;
         this.mapKeys = null;
         this.mapSpeeches = null;
         this.mapsDiscovered = null;
         this.mapCoins = this.copyArray(4,this.mapCoins_reset);
         this.mapCoins_temp = this.copyArray(4,this.mapCoins_reset);
         this.mapKeys = this.copyArray(3,this.mapKeys_reset);
         this.mapKeys_temp = this.copyArray(3,this.mapKeys_reset);
         this.mapSpeeches = this.copyArray(2,this.mapSpeeches_reset);
         this.mapsDiscovered = new Array();
         this.coins = 0;
      }
      
      public function resetPaint() : void
      {
         this.mapPaint = this.copyArray(2,this.mapPaint_reset);
      }
      
      public function logEvents() : void
      {
         var s:* = 0;
         var f:* = 0;
         var i:* = 0;
         var eventCount:* = 0;
         var events:Array = [];
         var eventTexts:Array = [];
         while(s < this.tasDataObject.data.scenes.length)
         {
            f = 0;
            while(f < this.tasDataObject.data.scenes[s].frames.length)
            {
               i = 0;
               while(i < this.tasDataObject.data.scenes[s].frames[f].events.length)
               {
                  eventCount++;
                  events.push(this.tasDataObject.data.scenes[s].frames[f].events[i]);
                  eventTexts.push(this.tasDataObject.data.scenes[s].frames[f].events[i].type);
                  i++;
               }
               f++;
            }
            s++;
         }
         this.eventsObject.data.eventCount = eventCount;
         this.eventsObject.data.events = events;
         this.eventsObject.data.eventTexts = eventTexts;
      }
      
      public function saveGame() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         if(this.level > 0 && this.autoSavingOn)
         {
            _loc1_ = 0;
            _loc2_ = 0;
            _loc3_ = 0;
            _loc4_ = 0;
            this.saveDataObject.data.level = this.level;
            this.saveDataObject.data.coins = this.coins;
            this.saveDataObject.data.curCheck_num = this.curCheck_num;
            this.saveDataObject.data.curCheck_mapRow = this.curCheck_mapRow;
            this.saveDataObject.data.curCheck_mapCol = this.curCheck_mapCol;
            this.saveDataObject.data.deaths = this.deaths;
            this.saveDataObject.data.mapRow = this.mapRow;
            this.saveDataObject.data.mapCol = this.mapCol;
            this.saveDataObject.data.playerColor = this.playerColor;
            this.saveDataObject.data.inMainGame = this.inMainGame;
            this.saveDataObject.data.mute_sfx = this.mute_sfx;
            this.saveDataObject.data.mute_music = this.mute_music;
            this.saveDataObject.data.curQuality = this.curQuality;
            this.saveDataObject.data.autoSavingOn = this.autoSavingOn;
            this.saveDataObject.data.speechBubblesOn = this.speechBubblesOn;
            this.saveDataObject.data.motionTrailsOn = this.motionTrailsOn;
            this.saveDataObject.data.dontShowGoldCutAgain = this.dontShowGoldCutAgain;
            if(this.wonLevel)
            {
               this.saveDataObject.data.inMainGame = false;
            }
            this.saveDataObject.data.mapsDiscovered = new Array();
            _loc1_ = 0;
            while(_loc1_ < this.mapsDiscovered.length)
            {
               this.saveDataObject.data.mapsDiscovered[_loc1_] = new Array();
               _loc2_ = 0;
               while(_loc2_ < this.mapsDiscovered[_loc1_].length)
               {
                  this.saveDataObject.data.mapsDiscovered[_loc1_][_loc2_] = this.mapsDiscovered[_loc1_][_loc2_];
                  _loc2_++;
               }
               _loc1_++;
            }
            this.saveDataObject.data.mapCoins = new Array();
            _loc1_ = 0;
            while(_loc1_ < this.mapCoins.length)
            {
               this.saveDataObject.data.mapCoins[_loc1_] = new Array();
               _loc2_ = 0;
               while(_loc2_ < this.mapCoins[_loc1_].length)
               {
                  this.saveDataObject.data.mapCoins[_loc1_][_loc2_] = new Array();
                  _loc3_ = 0;
                  while(_loc3_ < this.mapCoins[_loc1_][_loc2_].length)
                  {
                     this.saveDataObject.data.mapCoins[_loc1_][_loc2_][_loc3_] = new Array();
                     _loc4_ = 0;
                     while(_loc4_ < this.mapCoins[_loc1_][_loc2_][_loc3_].length)
                     {
                        this.saveDataObject.data.mapCoins[_loc1_][_loc2_][_loc3_][_loc4_] = this.mapCoins[_loc1_][_loc2_][_loc3_][_loc4_];
                        _loc4_++;
                     }
                     _loc3_++;
                  }
                  _loc2_++;
               }
               _loc1_++;
            }
            this.saveDataObject.data.mapKeys = new Array();
            _loc1_ = 0;
            while(_loc1_ < this.mapKeys.length)
            {
               this.saveDataObject.data.mapKeys[_loc1_] = new Array();
               _loc2_ = 0;
               while(_loc2_ < this.mapKeys[_loc1_].length)
               {
                  this.saveDataObject.data.mapKeys[_loc1_][_loc2_] = new Array();
                  _loc3_ = 0;
                  while(_loc3_ < this.mapKeys[_loc1_][_loc2_].length)
                  {
                     this.saveDataObject.data.mapKeys[_loc1_][_loc2_][_loc3_] = this.mapKeys[_loc1_][_loc2_][_loc3_];
                     _loc3_++;
                  }
                  _loc2_++;
               }
               _loc1_++;
            }
            this.saveDataObject.data.mapPaint = new Array();
            _loc1_ = 0;
            while(_loc1_ < this.mapPaint.length)
            {
               this.saveDataObject.data.mapPaint[_loc1_] = new Array();
               _loc2_ = 0;
               while(_loc2_ < this.mapPaint[_loc1_].length)
               {
                  this.saveDataObject.data.mapPaint[_loc1_][_loc2_] = this.mapPaint[_loc1_][_loc2_];
                  _loc2_++;
               }
               _loc1_++;
            }
            this.saveDataObject.data.mapSpeeches = new Array();
            _loc1_ = 0;
            while(_loc1_ < this.mapSpeeches.length)
            {
               this.saveDataObject.data.mapSpeeches[_loc1_] = new Array();
               _loc2_ = 0;
               while(_loc2_ < this.mapSpeeches[_loc1_].length)
               {
                  this.saveDataObject.data.mapSpeeches[_loc1_][_loc2_] = this.mapSpeeches[_loc1_][_loc2_];
                  _loc2_++;
               }
               _loc1_++;
            }
            this.saveDataObject.flush();
         }
      }
      
      public function loadGame() : void
      {
         var _loc1_:Number = 0;
         var _loc2_:Number = 0;
         var _loc3_:Number = 0;
         var _loc4_:Number = 0;
         var _loc5_:Boolean = this.mute_music;
         this.justLoaded = false;
         this.level = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(this
         .saveDataObject.data.level))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.coins = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(this
         .saveDataObject.data.coins))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.curCheck_num = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(this
         .saveDataObject.data.curCheck_num))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.curCheck_mapRow = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(this
         .saveDataObject.data.curCheck_mapRow))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.curCheck_mapCol = this.saveDataObject.data.curCheck_mapCol;
         this.deaths = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(this
         .saveDataObject.data.deaths))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.mapRow = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(this
         .saveDataObject.data.mapRow))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.mapCol = this.saveDataObject.data.mapCol;
         this.playerColor = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(this
         .saveDataObject.data.playerColor))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.inMainGame = Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(this
         .saveDataObject.data.inMainGame))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.mute_sfx = Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(this
         .saveDataObject.data.mute_sfx))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.mute_music = Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(this
         .saveDataObject.data.mute_music))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.curQuality = this.saveDataObject.data.curQuality;
         this.autoSavingOn = Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(this
         .saveDataObject.data.autoSavingOn))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.speechBubblesOn = Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(this
         .saveDataObject.data.speechBubblesOn))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.motionTrailsOn = Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(this
         .saveDataObject.data.motionTrailsOn))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.dontShowGoldCutAgain = Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(Boolean(this
         .saveDataObject.data.dontShowGoldCutAgain))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         if(this.mute_music && !_loc5_)
         {
            this.stopMusic();
         }
         else if(!this.mute_music && _loc5_)
         {
            this.playMusic();
         }
         this.mapsDiscovered = new Array();
         _loc1_ = 0;
         while(_loc1_ < this.saveDataObject.data.mapsDiscovered.length)
         {
            this.mapsDiscovered[_loc1_] = new Array();
            _loc2_ = 0;
            while(_loc2_ < this.saveDataObject.data.mapsDiscovered[_loc1_].length)
            {
               this.mapsDiscovered[_loc1_][_loc2_] = this.saveDataObject.data.mapsDiscovered[_loc1_][_loc2_];
               _loc2_++;
            }
            _loc1_++;
         }
         this.mapCoins = new Array();
         _loc1_ = 0;
         while(_loc1_ < this.saveDataObject.data.mapCoins.length)
         {
            this.mapCoins[_loc1_] = new Array();
            _loc2_ = 0;
            while(_loc2_ < this.saveDataObject.data.mapCoins[_loc1_].length)
            {
               this.mapCoins[_loc1_][_loc2_] = new Array();
               _loc3_ = 0;
               while(_loc3_ < this.saveDataObject.data.mapCoins[_loc1_][_loc2_].length)
               {
                  this.mapCoins[_loc1_][_loc2_][_loc3_] = new Array();
                  _loc4_ = 0;
                  while(_loc4_ < this.saveDataObject.data.mapCoins[_loc1_][_loc2_][_loc3_].length)
                  {
                     this.mapCoins[_loc1_][_loc2_][_loc3_][_loc4_] = this.saveDataObject.data.mapCoins[_loc1_][_loc2_][_loc3_][_loc4_];
                     _loc4_++;
                  }
                  _loc3_++;
               }
               _loc2_++;
            }
            _loc1_++;
         }
         this.mapKeys = new Array();
         _loc1_ = 0;
         while(_loc1_ < this.saveDataObject.data.mapKeys.length)
         {
            this.mapKeys[_loc1_] = new Array();
            _loc2_ = 0;
            while(_loc2_ < this.saveDataObject.data.mapKeys[_loc1_].length)
            {
               this.mapKeys[_loc1_][_loc2_] = new Array();
               _loc3_ = 0;
               while(_loc3_ < this.saveDataObject.data.mapKeys[_loc1_][_loc2_].length)
               {
                  this.mapKeys[_loc1_][_loc2_][_loc3_] = this.saveDataObject.data.mapKeys[_loc1_][_loc2_][_loc3_];
                  _loc3_++;
               }
               _loc2_++;
            }
            _loc1_++;
         }
         this.mapPaint = new Array();
         _loc1_ = 0;
         while(_loc1_ < this.saveDataObject.data.mapPaint.length)
         {
            this.mapPaint[_loc1_] = new Array();
            _loc2_ = 0;
            while(_loc2_ < this.saveDataObject.data.mapPaint[_loc1_].length)
            {
               this.mapPaint[_loc1_][_loc2_] = this.saveDataObject.data.mapPaint[_loc1_][_loc2_];
               _loc2_++;
            }
            _loc1_++;
         }
         this.mapSpeeches = new Array();
         _loc1_ = 0;
         while(_loc1_ < this.saveDataObject.data.mapSpeeches.length)
         {
            this.mapSpeeches[_loc1_] = new Array();
            _loc2_ = 0;
            while(_loc2_ < this.saveDataObject.data.mapSpeeches[_loc1_].length)
            {
               this.mapSpeeches[_loc1_][_loc2_] = this.saveDataObject.data.mapSpeeches[_loc1_][_loc2_];
               _loc2_++;
            }
            _loc1_++;
         }
         if(this.inMainGame)
         {
            this.wonLevel = false;
            this.enumerateMapCol();
            this.g.gotoAndStop("l" + this.level + "_" + this.mapCol + this.mapRow);
            if(this.curQuality == "low")
            {
               stage.quality = StageQuality.LOW;
            }
            else if(this.curQuality == "high")
            {
               stage.quality = StageQuality.HIGH;
            }
            this.focusOnGame();
            this.getGameElements();
            this.updateBars();
            this.setCurCheck(this.g["c" + this.curCheck_num]);
            this.screenWipe();
            this.player.gotoAndStop(this.playerColor);
            this.playerAtCheck(false);
            this.initEnemies();
            this.hideSpeech();
            this.initEnemiesStop();
            this.initCoins();
            this.initKeys();
            this.initPaint();
            this.getWallTiles();
            this.showSpeech(this.getMapSpeech());
            _loc1_ = 0;
            while(_loc1_ < this.mapKeys[this.level].length)
            {
               if(this.mapKeys[this.level][_loc1_][2] == this.mapCol && this.mapKeys[this.level][_loc1_][3] == this.mapRow && this.mapKeys[this.level][_loc1_][4])
               {
                  this.walls["d" + _loc1_].gotoAndStop("open");
               }
               _loc1_++;
            }
         }
         else
         {
            this.enumerateMapCol();
            this.nextLevel();
            this.focusOnGame();
            this.updateBars();
         }
      }
      
      public function initTasData() : void
      {
         this.tasDataObject = SharedObject.getLocal("TWHG3TAS");
         if(!this.tasDataObject.data.scenes)
         {
            this.tasMode = "write";
            this.tasDataObject.data.scenes = new Array();
         }
         else
         {
            this.tasMode = "read";
         }
      }
      
      public function saveTasData() : void
      {
         this.tasDataSave1 = SharedObject.getLocal("TWHG3TAS_Save_1");
         this.tasDataSave1.data.scenes = this.copyTasScenes(this.tasDataObject.data.scenes);
         this.tasDataSave1.flush();
      }
      
      public function loadTasData() : void
      {
         this.tasDataSave1 = SharedObject.getLocal("TWHG3TAS_Save_1");
         if(this.tasDataSave1.data.scenes)
         {
            this.tasDataObject.data.scenes = this.copyTasScenes(this.tasDataSave1.data.scenes);
            this.tasDataObject.flush();
            while(this.scene > this.tasDataObject.data.scenes.length - 1)
            {
               var _loc1_:con_7 = this;
               var _loc2_:Number = Number(_loc1_.scene) - 1;
               _loc1_.scene = _loc2_;
            }
            this.currentSceneFrame = 0;
            this.loadScene(this.scene,this.currentSceneFrame);
         }
      }
      
      public function copyTasScenes(scenes:*) : Array
      {
         var scenes2:Array = [];
         var i:Number = 0;
         while(i < scenes.length)
         {
            scenes2.push(this.copyTasScene(scenes[i]));
            i++;
         }
         return scenes2;
      }
      
      public function copyTasScene(scene:*) : Object
      {
         var scene2:Object = {};
         scene2.frames = this.copyTasFrames(scene.frames);
         scene2.inMainGame = scene.inMainGame;
         scene2.locked = scene.locked;
         scene2.level = scene.level;
         scene2.sceneTransition = scene.sceneTransition;
         if(scene.curTip)
         {
            scene2.curTip = scene.curTip;
         }
         if(scene.mapCol)
         {
            scene2.mapCol = scene.mapCol;
         }
         if(scene.mapRow)
         {
            scene2.mapRow = scene.mapRow;
         }
         return scene2;
      }
      
      public function copyTasFrames(frames:*) : Array
      {
         var frames2:Array = [];
         var i:Number = 0;
         while(i < frames.length)
         {
            frames2.push(this.copyTasFrame(frames[i]));
            i++;
         }
         return frames2;
      }
      
      public function copyTasFrame(frame:*) : Object
      {
         var frame2:Object = {};
         if(frame.playerX)
         {
            frame2.playerX = frame.playerX;
         }
         if(frame.playerY)
         {
            frame2.playerY = frame.playerY;
         }
         if(frame.events)
         {
            frame2.events = this.copyTasEvents(frame.events);
         }
         if(frame.inputTexts)
         {
            frame2.inputTexts = this.copyTasInputs(frame.inputTexts);
         }
         return frame2;
      }
      
      public function copyTasEvents(events:*) : Array
      {
         var events2:Array = [];
         var i:Number = 0;
         while(i < events.length)
         {
            events2.push(this.copyTasEvent(events[i]));
            i++;
         }
         return events2;
      }
      
      public function copyTasEvent(event:*) : Object
      {
         var event2:Object = {};
         event2.id = event.id;
         event2.type = event.type;
         return event2;
      }
      
      public function copyTasInputs(inputs:*) : Array
      {
         return this.copyArray(1,inputs);
      }
      
      public function noWallsCheat() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = 0;
         while(_loc2_ < this.tilesVer)
         {
            this.wallTiles[_loc2_] = new Array();
            _loc1_ = 0;
            while(_loc1_ < this.tilesHor)
            {
               this.wallTiles[_loc2_][_loc1_] = 0;
               _loc1_++;
            }
            _loc2_++;
         }
      }
      
      public function finalCutscene() : void
      {
         if(this.g.startCut && this.player.hitTestObject(this.g.startCut) && !this.finalCutsceneOn)
         {
            this.finalCutsceneOn = true;
            this.finalCutscene_paused = false;
            this.finalCutscene_timer = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(2))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
            this.enemies.gotoAndPlay(2);
            this.enemies2.gotoAndPlay(1);
         }
         if(!this.finalCutsceneOn && this.mapCol == this.levelFinishes[this.level][4] && this.mapRow == this.levelFinishes[this.level][5])
         {
            this.enemies.gotoAndStop(1);
            this.enemies2.gotoAndStop(1);
            this.enemies3.gotoAndStop(1);
            this.enemies4.gotoAndStop(1);
         }
         if(this.finalCutsceneOn)
         {
            if(!this.gamePaused && !this.finalCutscene_paused)
            {
               var _loc1_:con_7 = this;
               var _loc2_:Number = _loc1_.finalCutscene_timer + 1;
               _loc1_.finalCutscene_timer = _loc2_;
            }
            if(this.g.leaveCut && this.player.hitTestObject(this.g.leaveCut) && this.finalCutscene_paused)
            {
               this.finalCutscene_paused = false;
               this.enemies.gotoAndPlay("leave");
               this.enemies2.gotoAndPlay("leave");
               this.enemies3.gotoAndPlay("leave");
               this.enemies4.gotoAndPlay("leave");
               this.finalCutscene_timer = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(1806))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
            }
            if(this.finalCutscene_timer == 3)
            {
               this.enemies3.gotoAndPlay(2);
            }
            else if(this.finalCutscene_timer == 4)
            {
               this.enemies4.gotoAndPlay(2);
            }
            else if(this.finalCutscene_timer == 50)
            {
               this.g.cutsceneSpeech1.speechBubble.gotoAndStop(17);
               this.g.cutsceneSpeech1.speechBubbleShadow.gotoAndStop(17);
               this.g.cutsceneSpeech1.alpha = this.speechAlpha;
               this.playSfx(this.sfx_speech);
            }
            else if(this.finalCutscene_timer == 125)
            {
               this.g.cutsceneSpeech1.alpha = 0;
            }
            else if(this.finalCutscene_timer == 155)
            {
               this.g.cutsceneSpeech1.speechBubble.gotoAndStop(18);
               this.g.cutsceneSpeech1.speechBubbleShadow.gotoAndStop(18);
               this.g.cutsceneSpeech1.alpha = this.speechAlpha;
               this.playSfx(this.sfx_speech);
            }
            else if(this.finalCutscene_timer == 230)
            {
               this.g.cutsceneSpeech1.alpha = 0;
            }
            else if(this.finalCutscene_timer == 260)
            {
               this.g.cutsceneSpeech1.speechBubble.gotoAndStop(19);
               this.g.cutsceneSpeech1.speechBubbleShadow.gotoAndStop(19);
               this.g.cutsceneSpeech1.alpha = this.speechAlpha;
               this.playSfx(this.sfx_speech);
            }
            else if(this.finalCutscene_timer == 335)
            {
               this.g.cutsceneSpeech1.alpha = 0;
            }
            else if(this.finalCutscene_timer == 365)
            {
               this.g.cutsceneSpeech1.speechBubble.gotoAndStop(20);
               this.g.cutsceneSpeech1.speechBubbleShadow.gotoAndStop(20);
               this.g.cutsceneSpeech1.alpha = this.speechAlpha;
               this.playSfx(this.sfx_speech);
            }
            else if(this.finalCutscene_timer == 440)
            {
               this.g.cutsceneSpeech1.alpha = 0;
            }
            else if(this.finalCutscene_timer == 470)
            {
               this.g.cutsceneSpeech1.speechBubble.gotoAndStop(21);
               this.g.cutsceneSpeech1.speechBubbleShadow.gotoAndStop(21);
               this.g.cutsceneSpeech1.alpha = this.speechAlpha;
               this.playSfx(this.sfx_speech);
            }
            else if(this.finalCutscene_timer == 545)
            {
               this.g.cutsceneSpeech1.alpha = 0;
            }
            else if(this.finalCutscene_timer == 575)
            {
               this.g.cutsceneSpeech1.speechBubble.gotoAndStop(17);
               this.g.cutsceneSpeech1.speechBubbleShadow.gotoAndStop(17);
               this.g.cutsceneSpeech1.alpha = this.speechAlpha;
               this.playSfx(this.sfx_speech);
            }
            else if(this.finalCutscene_timer == 650)
            {
               this.g.cutsceneSpeech1.alpha = 0;
            }
            else if(this.finalCutscene_timer == 680)
            {
               this.speechMc.speechBubble.gotoAndStop(22);
               this.speechMc.speechBubbleShadow.gotoAndStop(22);
               this.speechMc.alpha = this.speechAlpha;
               this.playSfx(this.sfx_speech);
            }
            else if(this.finalCutscene_timer == 755)
            {
               this.speechMc.alpha = 0;
            }
            else if(this.finalCutscene_timer == 785)
            {
               this.speechMc.speechBubble.gotoAndStop(23);
               this.speechMc.speechBubbleShadow.gotoAndStop(23);
               this.speechMc.alpha = this.speechAlpha;
               this.playSfx(this.sfx_speech);
            }
            else if(this.finalCutscene_timer == 860)
            {
               this.speechMc.alpha = 0;
            }
            else if(this.finalCutscene_timer == 890)
            {
               this.speechMc.speechBubble.gotoAndStop(24);
               this.speechMc.speechBubbleShadow.gotoAndStop(24);
               this.speechMc.alpha = this.speechAlpha;
               this.playSfx(this.sfx_speech);
            }
            else if(this.finalCutscene_timer == 965)
            {
               this.speechMc.alpha = 0;
            }
            else if(this.finalCutscene_timer == 995)
            {
               this.speechMc.speechBubble.gotoAndStop(25);
               this.speechMc.speechBubbleShadow.gotoAndStop(25);
               this.speechMc.alpha = this.speechAlpha;
               this.playSfx(this.sfx_speech);
            }
            else if(this.finalCutscene_timer == 1070)
            {
               this.speechMc.alpha = 0;
            }
            else if(this.finalCutscene_timer == 1100)
            {
               this.g.cutsceneSpeech1.speechBubble.gotoAndStop(26);
               this.g.cutsceneSpeech1.speechBubbleShadow.gotoAndStop(26);
               this.g.cutsceneSpeech1.alpha = this.speechAlpha;
               this.playSfx(this.sfx_speech);
            }
            else if(this.finalCutscene_timer == 1175)
            {
               this.g.cutsceneSpeech1.alpha = 0;
            }
            else if(this.finalCutscene_timer == 1205)
            {
               this.speechMc.speechBubble.gotoAndStop(27);
               this.speechMc.speechBubbleShadow.gotoAndStop(27);
               this.speechMc.alpha = this.speechAlpha;
               this.playSfx(this.sfx_speech);
            }
            else if(this.finalCutscene_timer == 1280)
            {
               this.speechMc.alpha = 0;
            }
            else if(this.finalCutscene_timer == 1310)
            {
               this.speechMc.speechBubble.gotoAndStop(28);
               this.speechMc.speechBubbleShadow.gotoAndStop(28);
               this.speechMc.alpha = this.speechAlpha;
               this.playSfx(this.sfx_speech);
            }
            else if(this.finalCutscene_timer == 1385)
            {
               this.speechMc.alpha = 0;
            }
            else if(this.finalCutscene_timer == 1415)
            {
               this.g.cutsceneSpeech1.speechBubble.gotoAndStop(29);
               this.g.cutsceneSpeech1.speechBubbleShadow.gotoAndStop(29);
               this.g.cutsceneSpeech1.alpha = this.speechAlpha;
               this.playSfx(this.sfx_speech);
            }
            else if(this.finalCutscene_timer == 1490)
            {
               this.g.cutsceneSpeech1.alpha = 0;
            }
            else if(this.finalCutscene_timer == 1520)
            {
               this.speechMc.speechBubble.gotoAndStop(30);
               this.speechMc.speechBubbleShadow.gotoAndStop(30);
               this.speechMc.alpha = this.speechAlpha;
               this.playSfx(this.sfx_speech);
            }
            else if(this.finalCutscene_timer == 1595)
            {
               this.speechMc.alpha = 0;
            }
            else if(this.finalCutscene_timer == 1625)
            {
               this.g.cutsceneSpeech1.speechBubble.gotoAndStop(31);
               this.g.cutsceneSpeech1.speechBubbleShadow.gotoAndStop(31);
               this.g.cutsceneSpeech1.alpha = this.speechAlpha;
               this.playSfx(this.sfx_speech);
            }
            else if(this.finalCutscene_timer == 1700)
            {
               this.g.cutsceneSpeech1.alpha = 0;
            }
            else if(this.finalCutscene_timer == 1730)
            {
               this.g.cutsceneSpeech1.speechBubble.gotoAndStop(32);
               this.g.cutsceneSpeech1.speechBubbleShadow.gotoAndStop(32);
               this.g.cutsceneSpeech1.alpha = this.speechAlpha;
               this.playSfx(this.sfx_speech);
            }
            else if(this.finalCutscene_timer == 1805 && !this.finalCutscene_paused)
            {
               this.g.cutsceneSpeech1.alpha = 0;
               this.finalCutscene_paused = true;
            }
            else if(this.finalCutscene_timer == 1806)
            {
               this.g.cutsceneSpeech1.speechBubble.gotoAndStop(33);
               this.g.cutsceneSpeech1.speechBubbleShadow.gotoAndStop(33);
               this.g.cutsceneSpeech1.alpha = this.speechAlpha;
               this.playSfx(this.sfx_speech);
            }
            else if(this.finalCutscene_timer == 1925 && !this.finalCutscene_paused)
            {
               this.g.cutsceneSpeech1.alpha = 0;
               this.finalCutscene_paused = true;
            }
            else if(this.finalCutscene_timer == 1960)
            {
               this.g.cutsceneSpeech1.speechBubble.gotoAndStop(34);
               this.g.cutsceneSpeech1.speechBubbleShadow.gotoAndStop(34);
               this.g.cutsceneSpeech1.alpha = this.speechAlpha;
               this.playSfx(this.sfx_speech);
            }
            else if(this.finalCutscene_timer == 2035)
            {
               this.g.cutsceneSpeech1.alpha = 0;
            }
            else if(this.finalCutscene_timer == 2065)
            {
               this.walls.cutDoor.gotoAndPlay(2);
               this.playSfx(this.sfx_door);
            }
            else if(this.finalCutscene_timer == 2215)
            {
               this.g.cutsceneSpeech2.speechBubble.gotoAndStop(35);
               this.g.cutsceneSpeech2.speechBubbleShadow.gotoAndStop(35);
               this.g.cutsceneSpeech2.alpha = this.speechAlpha;
               this.playSfx(this.sfx_speech);
            }
            else if(this.finalCutscene_timer == 2290)
            {
               this.g.cutsceneSpeech2.alpha = 0;
            }
            else if(this.finalCutscene_timer == 2320)
            {
               this.g.cutsceneSpeech1.speechBubble.gotoAndStop(36);
               this.g.cutsceneSpeech1.speechBubbleShadow.gotoAndStop(36);
               this.g.cutsceneSpeech1.alpha = this.speechAlpha;
               this.playSfx(this.sfx_speech);
            }
            else if(this.finalCutscene_timer == 2395)
            {
               this.g.cutsceneSpeech1.alpha = 0;
            }
            else if(this.finalCutscene_timer == 2425)
            {
               this.g.cutsceneSpeech1.speechBubble.gotoAndStop(37);
               this.g.cutsceneSpeech1.speechBubbleShadow.gotoAndStop(37);
               this.g.cutsceneSpeech1.alpha = this.speechAlpha;
               this.playSfx(this.sfx_speech);
            }
            else if(this.finalCutscene_timer == 2500)
            {
               this.g.cutsceneSpeech1.alpha = 0;
            }
            else if(this.finalCutscene_timer == 2530)
            {
               this.g.cutsceneSpeech2.speechBubble.gotoAndStop(38);
               this.g.cutsceneSpeech2.speechBubbleShadow.gotoAndStop(38);
               this.g.cutsceneSpeech2.alpha = this.speechAlpha;
               this.playSfx(this.sfx_speech);
            }
            else if(this.finalCutscene_timer == 2605)
            {
               this.g.cutsceneSpeech2.alpha = 0;
            }
            else if(this.finalCutscene_timer == 2635)
            {
               this.g.cutsceneSpeech1.speechBubble.gotoAndStop(39);
               this.g.cutsceneSpeech1.speechBubbleShadow.gotoAndStop(39);
               this.g.cutsceneSpeech1.alpha = this.speechAlpha;
               this.playSfx(this.sfx_speech);
            }
            else if(this.finalCutscene_timer == 2710)
            {
               this.g.cutsceneSpeech1.alpha = 0;
            }
            else if(this.finalCutscene_timer == 2905)
            {
               this.finalCutsceneOn = false;
               this.finalCutscene_paused = false;
               this.wonGame = false;
               this.wonLevel = false;
               this.invincible = false;
               this.level = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(6))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
               this.g.gotoAndStop("submit1");
               this.focusOnGame();
               this.getGameElements();
               this.updateBars();
               this.setCurCheck(this.g.c0);
               this.playerAtCheck(false);
               this.hideSpeech();
               this.initEnemiesStop();
               this.getWallTiles();
               this.speechOn = false;
               this.delayedSpeechOn = false;
               this.dontShowGoldCutAgain = false;
               this.showSpeech(this.getMapSpeech());
               this.screenWipe();
            }
         }
      }
      
      public function wonGameFadeOut() : void
      {
         if(this.wonGame)
         {
            this.player.alpha -= this.wonGameFadeSpeed;
            this.player2.alpha = 0;
            this.player3.alpha = 0;
            this.player4.alpha = 0;
            if(this.finalCutscene_paused && this.finalCutscene_timer < 1928)
            {
               this.finalCutscene_paused = false;
               this.enemies.gotoAndPlay("lastPart1");
               this.enemies2.gotoAndPlay("lastPart2");
               this.enemies3.gotoAndPlay("lastPart3");
               this.enemies4.gotoAndPlay("lastPart4");
               this.finalCutscene_timer = 1928;
            }
         }
      }
      
      public function handleLoadSuccessful(param1:Event) : void
      {
         trace("it worked! " + this.nameToSend + " / " + this.scoreToSend);
         this.goUrl(this.url_highscores);
         this.keyboard = new Array();
         this.nameToSend = "placeholder123";
         this.scoreToSend = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(1234567))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.scoreSent = false;
      }
      
      public function handleLoadError(param1:IOErrorEvent) : void
      {
      }
      
      public function createTextFormat(size:*, color:*, align:*, font:*, bold:*) : TextFormat
      {
         var tf:* = new TextFormat();
         tf.size = size;
         tf.color = color;
         tf.align = align;
         tf.font = font;
         tf.bold = bold;
         return tf;
      }
      
      public function initTextFormats() : void
      {
         this.font1 = "Arial";
         this.tformat = {};
         this.tformat.debug = this.createTextFormat(16,this.COLOR.WHITE,TextFormatAlign.LEFT,this.font1,false);
      }
      
      public function createTextfield(x:*, y:*, w:*, h:*) : TextField
      {
         var t:* = new TextField();
         t.x = x - 450;
         t.y = y - 300;
         t.width = w;
         t.height = h;
         t.selectable = false;
         t.mouseEnabled = false;
         this.addChild(t);
         return t;
      }
      
      public function resizeDebugTextfields() : void
      {
         this.tformat.debug.size = 10;
         var spacing:* = 12;
         var marginWidth:* = 83;
         this.debugLineCount = 40;
         this.tfield.debug.left = [];
         this.tfield.debug.right = [];
         var i:* = 0;
         while(i < this.debugLineCount)
         {
            this.tfield.debug.left.push(this.createTextfield(-marginWidth,i * spacing,marginWidth + 10,spacing * 2));
            this.tfield.debug.left[i].defaultTextFormat = this.tformat.debug;
            this.tfield.debug.right.push(this.createTextfield(900 - 10,i * spacing,marginWidth + 20,spacing * 2));
            this.tfield.debug.right[i].defaultTextFormat = this.tformat.debug;
            i++;
         }
      }
      
      public function initDebugTextfields() : void
      {
         this.tfield.debug = {};
         this.tfield.debug.left = [];
         this.tfield.debug.right = [];
         this.debugLineCount = 0;
         this.resizeDebugTextfields();
      }
      
      public function initTextfields() : void
      {
         this.tfield = {};
         this.initDebugTextfields();
         this.__tasText = this.createTextfield(10,100,900,600);
         this.__tasText.defaultTextFormat = this.createTextFormat(400,this.COLOR.WHITE,TextFormatAlign.CENTER,"Arial",true);
         this.__tasText.alpha = 0.1;
         this.__tasText.text = "TAS";
         this.__toolAssistText = this.createTextfield(0,510,875,50);
         this.__toolAssistText.defaultTextFormat = this.createTextFormat(20,this.COLOR.BLACK,TextFormatAlign.RIGHT,"Arial",false);
         this.__toolAssistText.text = "";
      }
      
      public function initText() : void
      {
         this.initTextFormats();
         this.initTextfields();
      }
      
      public function debugIGT() : *
      {
         lines = ["TIME"];
         lines.push("Session: " + this.framesSinceLaunch);
         return lines;
      }
      
      public function debugScene() : *
      {
         var lines:* = ["SCENE"];
         lines.push("Scene: " + (this.scene + 1) + "/" + this.tasDataObject.data.scenes.length);
         lines.push("Locked: " + this.tasDataObject.data.scenes[this.scene].locked);
         lines.push("Trans.: " + this.tasDataObject.data.scenes[this.scene].sceneTransition);
         if(this.scene > 0)
         {
            lines.push("Last scene: " + this.tasDataObject.data.scenes[this.scene - 1].frames.length);
         }
         return lines;
      }
      
      public function eventDescription(event:*) : String
      {
         return event.type + " " + event.id;
      }
      
      public function debugFrame() : *
      {
         var lines:* = ["FRAME"];
         lines.push("Frame: " + (this.currentSceneFrame + 1) + "/" + this.tasDataObject.data.scenes[this.scene].frames.length);
         lines.push("Player: " + this.tasDataObject.data.scenes[this.scene].frames[this.currentSceneFrame].playerX + ", " + this.tasDataObject.data.scenes[this.scene].frames[this.currentSceneFrame].playerY);
         lines.push("Inputs: [" + this.tasDataObject.data.scenes[this.scene].frames[this.currentSceneFrame].inputTexts + "]");
         lines.push("Events:");
         var i:* = 0;
         while(i < this.tasDataObject.data.scenes[this.scene].frames[this.currentSceneFrame].events.length)
         {
            lines.push(this.eventDescription(this.tasDataObject.data.scenes[this.scene].frames[this.currentSceneFrame].events[i]));
            i++;
         }
         return lines;
      }
      
      public function debugDebugLog() : *
      {
         var lines:* = ["LOG"];
         lines.push("Frame: " + this.debugMessageTime);
         lines.push(this.debugMessage);
         return lines;
      }
      
      public function debugPlayer() : *
      {
         var lines:* = ["PLAYER"];
         lines.push("Pos: " + this.player.x + ", " + this.player.y);
         lines.push("Align: " + this.player.x % 4 + ", " + this.player.y % 4);
         lines.push("Change: " + (this.player.x - this.playerPreviousX) + ", " + (this.player.y - this.playerPreviousY));
         return lines;
      }
      
      public function debugCheckpoints() : *
      {
         var lines:* = ["CHECKPOINT"];
         lines.push("Current: " + this.curCheck_mapCol + this.curCheck_mapRow + "-" + this.curCheck_num);
         return lines;
      }
      
      public function debugTips() : *
      {
         var lines:* = ["TIPS"];
         lines.push("inMainGame: " + this.inMainGame);
         lines.push("skipTipDelay: " + this.skipTipDelay);
         lines.push("spaceDown: " + !!this.keyboard[Keyboard.SPACE]);
         return lines;
      }
      
      public function debugInstructions() : *
      {
         var lines:* = ["INSTRUCTIONS"];
         lines.push("Write: Q/W");
         lines.push("Read: A/S");
         lines.push("Back: Z/X");
         lines.push("Scene: </>");
         lines.push("Safe mode: B");
         lines.push("Safe enabled: " + this.safeMode);
         return lines;
      }
      
      public function getResolution() : Object
      {
         var oldScaleMode:* = stage.scaleMode;
         var resolution:* = {};
         stage.scaleMode = StageScaleMode.NO_SCALE;
         resolution.width = stage.stageWidth;
         resolution.height = stage.stageHeight;
         stage.scaleMode = oldScaleMode;
         return resolution;
      }
      
      public function debugRender() : Array
      {
         var lines:* = ["RENDER"];
         lines.push("Quality: " + stage.quality);
         lines.push("Res: " + this.resolution.width + "x" + this.resolution.height);
         lines.push("Press R to update");
         return lines;
      }
      
      public function initDebug() : void
      {
         this.framesSinceLaunch = 0;
         this.debugMessage = "";
         this.debugMessageTime = 0;
         this.debugFunctions = {};
         this.debugFunctions.left = [this.debugIGT,this.debugScene,this.debugFrame,this.debugRender,this.debugDebugLog];
         this.debugFunctions.right = [this.debugPlayer,this.debugCheckpoints,this.debugTips,this.debugInstructions];
      }
      
      public function evaluateDebugSections(functions:*) : *
      {
         var sections:* = [];
         var i:* = 0;
         while(i < functions.length)
         {
            sections.push(functions[i]());
            i++;
         }
         return sections;
      }
      
      public function zipDebugSections(sections:*, gapSize:*) : *
      {
         var i:* = 0;
         var j:* = 0;
         var lines:* = [];
         while(i < sections.length)
         {
            lines = lines.concat(sections[i]);
            j = 0;
            while(j < gapSize)
            {
               lines.push("");
               j++;
            }
            i++;
         }
         return lines;
      }
      
      public function setDebugColumn(side:*, lines:*) : void
      {
         var i:* = 0;
         while(i < this.tfield.debug[side].length && i < lines.length)
         {
            this.tfield.debug[side][i].text = lines[i];
            i++;
         }
         while(i < this.tfield.debug[side].length)
         {
            this.tfield.debug[side][i].text = "";
            i++;
         }
      }
      
      public function updateDebug() : void
      {
         var _loc1_:con_7 = this;
         var _loc2_:Number = Number(_loc1_.framesSinceLaunch) + 1;
         _loc1_.framesSinceLaunch = _loc2_;
         this.updateDebugText();
      }
      
      public function updateDebugText() : void
      {
         this.setDebugColumn("left",this.zipDebugSections(evaluateDebugSections(this.debugFunctions["left"]),1));
         this.setDebugColumn("right",this.zipDebugSections(evaluateDebugSections(this.debugFunctions["right"]),1));
      }
      
      public function initHitArea() : void
      {
         this.hitAreaX = -30;
         this.hitAreaY = -30;
         this.hitAreaI = 60;
         this.hitAreaJ = 60;
         this.hitAreaDX = 1;
         this.hitAreaDY = 1;
         this.hitAreaArray = [];
         this.hitGridX = 300;
         this.hitGridY = 300;
         this.hitGridDX = 9;
         this.hitGridDY = 9;
         this.hitGridArray = [];
         this.updateHitAreaRunCount = 0;
      }
      
      public function initColor() : void
      {
         this.COLOR = {};
         this.COLOR.WHITE = 16777215;
         this.COLOR.LIGHT_GRAY = 11184810;
         this.COLOR.DARK_GRAY = 3355443;
         this.COLOR.BLACK = 0;
         this.COLOR.ANTISPLICE = 1052688;
         this.COLOR.RED = 16711680;
         this.COLOR.PLAYER_RED = 16711680;
         this.COLOR.PLAYER_GREEN = 39168;
         this.COLOR.PLAYER_BLUE = 255;
         this.COLOR.PLAYER_YELLOW = 16763904;
         this.COLOR.PLAYER_GRAY = 5592405;
      }
      
      internal function frame1() : *
      {
         this.restrictMenu = true;
         this.resolution = this.getResolution();
         this.initColor();
         this.initText();
         this.initDebug();
         this.initHitArea();
         this.framesSinceHitEnemies = 0;
         this.hitEnemiesRunCount = 0;
         this.framesSinceSafe = 0;
         this.safeCount = 0;
         this.barDisplay = 0;
         this.saveDataObject = SharedObject.getLocal("TWHG3");
         this.eventsObject = SharedObject.getLocal("TWHG3TAS_events");
         this.initTasData();
         this.safeMode = true;
         this.tasAutoPlay = false;
         this.currentSceneFrame = 0;
         this.scene = -1;
         this.level = 0;
         this.inMainGame = true;
         this.goToNextScene("gameLoad");
         this.progressForwards = false;
         this.progressBackwards = false;
         this.progressForwardsPrevious = true;
         this.playerPreviousX = 0;
         this.playerPreviousY = 0;
         this.initKeyboards();
         this.moveReady = false;
         this.gamePaused = false;
         this.speed = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(4))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.playerSizeWalls = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(25))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.enemyTolerance = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(2.5))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.dieFadeSpeed = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(0.05))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.mute_sfx = false;
         this.mute_music = false;
         this.curQuality = "high";
         this.autoSavingOn = true;
         this.speechBubblesOn = false;
         this.motionTrailsOn = true;
         this.enemiesStop = new Array();
         this.enemies2Stop = new Array();
         this.enemies3Stop = new Array();
         this.enemies4Stop = new Array();
         this.enemiesFrames = new Array();
         this.enemies2Frames = new Array();
         this.enemies3Frames = new Array();
         this.enemies4Frames = new Array();
         this.invincible = false;
         this.itemFade = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(0.2))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.playerResetFade1 = 0.05;
         this.playerResetFade2 = 1.5;
         this.justFinishedGoldCut = false;
         this.dontShowGoldCutAgain = false;
         this.speechShadow = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(2.5))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.deaths = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(0))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.coins = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(0))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.wonLevel = false;
         this.wonLevelTimer_total = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(30 * 4))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.speechOn = false;
         this.speechTimer_total = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(30 * 2.5))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.speechTimer_min = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(30))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.speechTimer = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(0))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.speechTimer_showAfterDie = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(30 * 1))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.speechAlpha = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(0.7))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.delayedSpeechOn = false;
         this.delayedSpeechTimer_total = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(30 * 0.75))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.shadow1 = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(0.5))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.shadow2 = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(0.3))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.shadow3 = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(0.1))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.maxChecks = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(20))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.maxDoors = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(20))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.mapLeft = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(13 + 11))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.mapRight = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(888 - 11))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.mapTop = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(50 + 11))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.mapBottom = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(550 - 11))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.justDied = false;
         this.justSwitchedMapWithCheck = false;
         this.doorOpenCutOn = false;
         this.doorOpenCutOn_gold = false;
         this.doorOpenCutTimer = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(0))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.doorOpenCutTimer_total = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(70))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.playerColor = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(1))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.justGotItem = false;
         this.mapsDiscovered = new Array();
         this.tileSize = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(25))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.halfTile = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(this
         .tileSize / 2))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.tilesHor = 36;
         this.tilesVer = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(24))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.menuHotkeyDelay = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(0))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.menuHotkeyDelay_total = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(30))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.skipTipDelay = 0;
         this.skipTipDelay_total = 30;
         this.justLoaded = false;
         this.gotSaveData = false;
         this.doorOpenFrame = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(40))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.justPlayedSfx = false;
         this.playerFadingIn = false;
         this.finalCutsceneOn = false;
         this.finalCutscene_timer = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(0))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.finalCutscene_paused = false;
         this.wonGame = false;
         this.wonGameFadeSpeed = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(0.02))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         if(this.saveDataObject.data.level > 0)
         {
            this.gotSaveData = true;
         }
         this.scriptRequest = new URLRequest("http://www.snubbyland.com/highscores_theWorldsHardestGame3.php");
         this.scriptLoader = new URLLoader();
         this.scriptVars = new URLVariables();
         this.nameToSend = "placeholder123";
         this.scoreToSend = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(1234567))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.scoreSent = false;
         this.mapCoins = new Array([],[[[],[],[false,false,false,false,false,false,false,false,false,false,false,false]],[[],[false,false,false,false,false,false,false,false,false,false,false,false],[false,false,false,false,false,false,false,false],[false,false,false,false,false,false,false,false,false,false,false,false]],[[],[],[]]],[[[],[false,false,false,false,false,false,false,false,false],[false,false,false,false,false,false,false,false,false,false,false,false],[false,false,false,false,false,false]],[[],[],[false,false,false,false,false,false,false,false,false,false,false,false]],[[],[],[false,false,false,false,false,false,false,false],[]]],[[[],[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false],[false,false,false,false,false,false,false,false,false,false]
         ,[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]],[[],[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false],[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false],[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]],[[],[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false],[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false],[]]],[[[],[],[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false],[],[],[]],[[],[false,false,false,false]
         ,[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false],[],[],[]],[[],[],[],[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false],[false,false,false,false],[]],[[],[],[false,false,false,false,false,false,false,false,false,false,false,false],[],[false,false,false,false,false,false
         ,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false],[]],[[],[],[],[],[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false],[]]],[[[],[],[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false],[false,false,false,false,false,false,false,false],[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false
         ,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]],[[],[],[],[false,false,false,false,false,false,false,false],[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]],[[],[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false],[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false],[false,false,false,false,false,false,false,false],[false,false,false,false,false,false,false,false,false,false,false,false
         ,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]],[[],[false,false,false,false,false,false,false,false,false,false,false,false,false,false],[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false],[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false
         ,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false
         ,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false
         ,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false],[false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]]]);
         this.mapCoins_temp = this.copyArray(4,this.mapCoins);
         this.mapCoins_reset = this.copyArray(4,this.mapCoins);
         this.levelCoins = new Array(0,this.countCoins(1),this.countCoins(2),this.countCoins(3),this.countCoins(4),this.countCoins(5));
         this.mapKeys = new Array([],[["A",2,"A",2,false],["C",2,"B",2,false],["C",2,"B",2,false],["B",1,"B",2,false],["B",3,"B",2,false]],[["A",1,"A",2,false],["A",3,"A",2,false],["A",2,"A",2,false],["A",2,"A",2,false],["C",2,"C",2,false],["C",3,"C",2,false],["C",3,"C",2,false],["C",3,"C",3,false],["C",1,"C",1,false],["C",1,"C",1,false]],[["B",1,"B",2,false],["A",2,"B",2,false],["C",2,"B",1,false],["A",1,"B",1,false],["B",3,"A",2,false],["A",1,"A",2,false],["C",1,"C",2,false],["C",1,"C",1,false],["C",1,"C",1,false],["C",1,"C",1,false],["C",1,"C",1,false],["C",1,"C",1,false],["C",1,"C",1,false],["C",1,"C",1,false],["C",1,"C",1,false],["C",1,"C",1,false],["A",3,"B",3,false],["A",3,"A",3,false],["A",3,"A",3,false],["C",3,"C",3,false],["C",3,"C",3,false],["C",3,"C",3,false],["C",3,"C",3,false],["C",3,"C",3,false],["C",3,"C",3,false],["C",3,"C",3,false]],[["B",1,"B",2,false],["E",5,"C",2,false],["D",2,"C",4,false],["B",4,"B",2,false],["A",2,"A",2,false]],[["A",4,"A",4,false],["A",4,"A",4,false],["B"
         ,4,"B",4,false],["B",4,"B",4,false],["C",4,"C",4,false],["C",4,"C",4,false],["D",4,"B",4,false],["C",3,"B",4,false],["B",3,"C",3,false],["B",3,"C",3,false],["C",2,"C",2,false],["C",2,"C",2,false],["C",2,"C",2,false],["C",1,"C",1,false],["C",1,"C",1,false],["D",1,"C",2,false],["D",1,"B",2,false],["D",1,"B",1,false],["D",1,"D",1,false],["D",1,"C",2,false],["D",1,"D",1,false],["D",2,"D",2,false],["D",3,"B",3,false],["D",1,"C",1,false]]);
         this.mapKeys_temp = this.copyArray(3,this.mapKeys);
         this.mapKeys_reset = this.copyArray(3,this.mapKeys);
         this.levelFinishes = new Array([],["C",2,1,14],["A",3,1,46],["B",2,1,48],["A",2,1,50],["A",2,0,1,"A",1,0]);
         this.levelStarts = new Array([],["A",2],["B",2],["B",2],["B",1],["A",4]);
         this.mapPaint = new Array([],["B",2,false,2,11],["C",1,false,3,41],["C",3,false,4,42],["A",2,false,5,43],["B",2,false,6,44]);
         this.mapPaint_reset = this.copyArray(2,this.mapPaint);
         this.mapSpeeches = new Array([0,"",0,1,2,13],[1,"A",2,6,false],[1,"B",2,7,false],[1,"C",2,8,false],[2,"B",2,45,false],[3,"B",2,47,false],[4,"B",1,49,false],[5,"A",4,51,false],[5,"D",3,74,false],[5,"A",2,75,false],[5,"A",1,76,false],[5,"A",3,77,false],[6,"",0,40,false]);
         this.mapSpeeches_reset = this.copyArray(2,this.mapSpeeches);
         this.deathSpeeches = new Array([50,52],[100,53],[500,54],[1000,55],[5000,56],[10000,57],[50000,58],[100000,59],[999999999,1]);
         this.randomDeathsSpeechInterval = Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(Number(10))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))));
         this.randomDeathSpeeches = new Array(3,4,5,12,15,16,60,61,62,63,64,65,66,67,68,69,70,71,72,73);
         this.mapEntrances = new Array([1,"A",2,1,"B",2,0],[1,"B",2,0,"A",2,1],[1,"B",2,1,"C",2,0],[1,"C",2,0,"B",2,1],[1,"B",2,2,"B",1,0],[1,"B",1,0,"B",2,2],[1,"B",2,3,"B",3,0],[1,"B",3,0,"B",2,3],[2,"B",2,2,"A",2,0],[2,"A",2,0,"B",2,2],[2,"B",2,3,"A",2,1],[2,"A",2,1,"B",2,3],[2,"B",2,1,"C",2,0],[2,"C",2,0,"B",2,1],[2,"C",2,1,"C",3,0],[2,"C",3,0,"C",2,1],[2,"C",2,2,"C",1,0],[2,"C",1,0,"C",2,2],[3,"B",2,2,"B",1,0],[3,"B",1,0,"B",2,2],[3,"B",2,4,"A",2,0],[3,"A",2,0,"B",2,4],[3,"B",2,3,"C",2,0],[3,"C",2,0,"B",2,3],[3,"B",2,5,"B",3,0],[3,"B",3,0,"B",2,5],[3,"A",2,2,"A",1,0],[3,"A",1,0,"A",2,2],[3,"B",1,2,"A",1,1],[3,"A",1,1,"B",1,2],[3,"B",3,1,"C",3,0],[3,"C",3,0,"B",3,1],[3,"C",2,1,"C",3,1],[3,"C",3,1,"C",2,1],[4,"B",2,0,"C",2,0],[4,"C",2,0,"B",2,0],[4,"C",2,2,"C",3,0],[4,"C",3,0,"C",2,2],[4,"C",3,1,"C",4,0],[4,"C",4,0,"C",3,1],[4,"C",4,1,"D",4,0],[4,"D",4,0,"C",4,1],[4,"D",4,1,"E",4,0],[4,"E",4,0,"D",4,1],[4,"E",4,1,"E",5,0],[4,"E",5,0,"E",4,1],[4,"D",2,0,"C",2,1],[4,"C",2,1,"D",2,0],[4,"C",4,2,"B"
         ,4,0],[4,"B",4,0,"C",4,2],[5,"C",4,1,"D",4,0],[5,"D",4,0,"C",4,1],[5,"C",3,0,"C",4,0],[5,"C",4,0,"C",3,0],[5,"C",3,1,"C",2,0],[5,"C",2,0,"C",3,1],[5,"C",2,2,"B",2,0],[5,"B",2,0,"C",2,2],[5,"D",2,0,"C",2,1],[5,"C",2,1,"D",2,0],[5,"B",3,0,"A",3,0],[5,"A",3,0,"B",3,0],[5,"C",1,1,"D",1,0],[5,"D",1,0,"C",1,1]);
         this.sfxChannel = new SoundChannel();
         this.musicChannel = new SoundChannel();
         this.music = new musicSound();
         this.sfx_blank = new blankSound();
         this.sfx_coin = new coinSound();
         this.sfx_die = new dieSound();
         this.sfx_win = new winSound();
         this.sfx_speech = new speechSound();
         this.sfx_tip = new tipSound();
         this.sfx_select = new selectSound();
         this.sfx_check = new checkSound();
         this.sfx_key = new keySound();
         this.sfx_door = new doorSound();
         this.sfx_paint = new paintSound();
         this.myContextMenu = new ContextMenu();
         stage.showDefaultContextMenu = false;
         this.myContextMenu.hideBuiltInItems();
         this.contextMenuItem1 = new ContextMenuItem("Created by: Stevie Critoph");
         this.contextMenuItem2 = new ContextMenuItem("Music by: SNAYK");
         this.contextMenuItem3 = new ContextMenuItem("Sponsored by: Addicting Games");
         this.contextMenuItem1.addEventListener(ContextMenuEvent.MENU_ITEM_SELECT,this.contextMenuClick);
         this.contextMenuItem2.addEventListener(ContextMenuEvent.MENU_ITEM_SELECT,this.contextMenuClick);
         this.contextMenuItem3.addEventListener(ContextMenuEvent.MENU_ITEM_SELECT,this.contextMenuClick);
         this.myContextMenu.customItems.push(this.contextMenuItem1);
         this.myContextMenu.customItems.push(this.contextMenuItem2);
         this.myContextMenu.customItems.push(this.contextMenuItem3);
         this.contextMenu = this.myContextMenu;
         this.resetCredits();
         this.url_snubbyLand = new URLRequest("http://snubbyland.com");
         this.url_music = new URLRequest("https://snayk.bandcamp.com/album/gore-wing");
         this.url_sponsor = new URLRequest("http://addictinggames.com");
         this.url_highscores = new URLRequest("http://www.snubbyland.com/highscores_theWorldsHardestGame3.php");
         this.initMainMenu();
         this.writeFrameData();
         this.initSfx();
         this.bars.menuButton.buttonMode = true;
         this.bars.sponsorButton.buttonMode = true;
         this.bars.snubbyLandButton.buttonMode = true;
         this.bars.menuButton.gotoAndStop(1);
         this.bars.sponsorButton.gotoAndStop(1);
         this.bars.snubbyLandButton.gotoAndStop(1);
         this.bars.menuButton.addEventListener(MouseEvent.CLICK,this.buttonClick);
         this.bars.menuButton.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover);
         this.bars.menuButton.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave);
         this.bars.sponsorButton.addEventListener(MouseEvent.CLICK,this.buttonClick);
         this.bars.sponsorButton.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover);
         this.bars.sponsorButton.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave);
         this.bars.snubbyLandButton.addEventListener(MouseEvent.CLICK,this.buttonClick);
         this.bars.snubbyLandButton.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover);
         this.bars.snubbyLandButton.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave);
         addEventListener(Event.ENTER_FRAME,this.main);
         stage.addEventListener(KeyboardEvent.KEY_DOWN,this.keyDownFunc);
         stage.addEventListener(KeyboardEvent.KEY_UP,this.keyUpFunc);
         stage.addEventListener(Event.DEACTIVATE,this.loseFocus);
         this.playMusic();
         this.getGameElements();
      }
   }
}


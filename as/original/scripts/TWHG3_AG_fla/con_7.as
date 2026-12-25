package TWHG3_AG_fla
{
   import adobe.utils.*;
   import flash.accessibility.*;
   import flash.desktop.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.filters.*;
   import flash.geom.*;
   import flash.globalization.*;
   import flash.media.*;
   import flash.net.*;
   import flash.net.drm.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.sampler.*;
   import flash.sensors.*;
   import flash.system.*;
   import flash.text.*;
   import flash.text.engine.*;
   import flash.text.ime.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   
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
         this.menuHotkeys();
         this.movement();
         if((this.nameToSend != "placeholder123" || this.scoreToSend != 1234567) && !this.scoreSent)
         {
            this.scriptLoader.addEventListener(Event.COMPLETE,this.handleLoadSuccessful);
            this.scriptLoader.addEventListener(IOErrorEvent.IO_ERROR,this.handleLoadError);
            this.scriptVars.nameSend = this.nameToSend;
            this.scriptVars.scoreSend = this.scoreToSend;
            this.scriptRequest.method = URLRequestMethod.POST;
            this.scriptRequest.data = this.scriptVars;
            this.scriptLoader.load(this.scriptRequest);
            this.scoreSent = true;
            trace("sending score");
         }
         if(!this.gamePaused)
         {
            if(this.level != 6)
            {
               this.advanceTips();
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
               this.fadeItems();
            }
            if(!this.moveReady && this.player.alpha > 0 && this.player.alpha < 1 && !this.doorOpenCutOn && !this.doorOpenCutOn_gold)
            {
               this.player.alpha -= this.dieFadeSpeed;
            }
            else if(!this.moveReady && this.player.alpha <= 0 && !this.doorOpenCutOn && !this.doorOpenCutOn_gold)
            {
               ++this.deaths;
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
                  this.curCheck_num = 1;
               }
               else if(this.player.hitTestObject(this.g.cContinue) && !this.wonLevel)
               {
                  this.g.cContinue.gotoAndPlay("blip");
                  this.showSpeech(this.mapSpeeches[0][5]);
                  this.justLoaded = true;
                  this.winLevel(this.level);
                  this.curCheck_num = 2;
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
                  if(this.creditsTimer > 0)
                  {
                     --this.creditsTimer;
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
            }
            this.player4.x = this.player3.x;
            this.player4.y = this.player3.y;
            this.player3.x = this.player2.x;
            this.player3.y = this.player2.y;
            this.player2.x = this.player.x;
            this.player2.y = this.player.y;
            if(this.speechOn && this.speechTimer > 0)
            {
               --this.speechTimer;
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
               --this.delayedSpeechTimer;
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
            if(this.level > 0 && this.level < 6)
            {
               this.hitChecks();
            }
            if(this.wonLevel && this.wonLevelTimer > 0)
            {
               --this.wonLevelTimer;
            }
            else if(this.wonLevel && this.wonLevelTimer <= 0)
            {
               if(this.justLoaded && this.gotSaveData)
               {
                  this.loadGame();
               }
               else if(!this.wonGame)
               {
                  this.nextLevel();
               }
            }
         }
         this.justPlayedSfx = false;
      }
      
      public function keyDownFunc(param1:KeyboardEvent) : void
      {
         this.keyboard[param1.keyCode] = true;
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
                  ++this.coins;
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
      
      public function die() : void
      {
         if(!this.gamePaused && !this.invincible)
         {
            if(this.finalCutsceneOn)
            {
               this.finalCutsceneOn = false;
               this.finalCutscene_timer = 0;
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
      
      public function gamePause() : void
      {
         var _loc1_:Number = NaN;
         if(!this.gamePaused && !this.wonGame && (this.nameToSend == "placeholder123" && this.scoreToSend == 1234567))
         {
            this.gamePaused = true;
            this.bars.gotoAndStop(2);
            this.initMenu();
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
               if(this.level == 5 && Boolean(this.g.paint))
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
                     if(Boolean(this.g["c" + _loc1_]) && this.g["c" + _loc1_].currentFrame != 1)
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
               if(this.g.white.currentFrame != 1)
               {
                  this.g.white.stop();
               }
            }
            else if(Boolean(this.g.tip) && this.playerColor == 6)
            {
               this.g.tip.square.rainbow.stop();
            }
         }
      }
      
      public function gameUnpause() : void
      {
         var _loc1_:Number = NaN;
         this.gamePaused = false;
         this.focusOnGame();
         this.removeMenu();
         this.bars.gotoAndStop(1);
         if(this.inMainGame)
         {
            if(!this.doorOpenCutOn && !this.doorOpenCutOn_gold && (this.player.alpha == 1 || this.playerFadingIn))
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
            if(this.level == 5 && Boolean(this.g.paint))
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
                  if(Boolean(this.g["c" + _loc1_]) && this.g["c" + _loc1_].currentFrame != 1)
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
         else if(Boolean(this.g.tip) && this.playerColor == 6)
         {
            this.g.tip.square.rainbow.play();
         }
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
            if(this.curTip == "1a")
            {
               this.curTip = "1b";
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
            }
            else if(this.curTip == "1b")
            {
               this.curTip = null;
               this.startLevel();
            }
            else
            {
               this.startLevel();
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
      
      public function updateBars() : *
      {
         this.bars.levelText.text = "Level:  " + this.level;
         if(this.level != 0 && this.mapRow != 0)
         {
            this.bars.levelText.text += " - " + this.mapCol + this.mapRow;
         }
         if(this.level == 6)
         {
            this.bars.levelText.text = "Level:  0";
         }
         if(this.coins < 0)
         {
            this.coins = 0;
         }
         this.bars.coinsText.htmlText = "Coins:  " + this.addCommas(this.coins) + " / " + this.addCommas(this.levelCoins[this.level]);
         if(this.level == 6)
         {
            this.bars.coinsText.htmlText = "Coins:  0 / 0";
         }
         this.bars.deathsText.text = "Deaths:  " + this.addCommas(this.deaths);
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
         this.playSfx(this.sfx_win);
      }
      
      public function nextLevel() : void
      {
         this.wonLevel = false;
         this.invincible = false;
         this.moveReady = true;
         this.inMainGame = false;
         this.skipTipDelay = this.skipTipDelay_total;
         this.mapsDiscovered = new Array();
         if(this.level == 0)
         {
            this.credits.removeEventListener(MouseEvent.CLICK,this.buttonClick);
            this.credits.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover);
            this.credits.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave);
         }
         ++this.level;
         this.coins = 0;
         this.mapRow = 0;
         this.updateBars();
         this.playSfx(this.sfx_tip);
         this.g.gotoAndStop("tip");
         if(this.level == 4)
         {
            this.g.bg.gotoAndStop(2);
         }
         else if(this.level == 5)
         {
            this.g.bg.gotoAndStop(3);
         }
         if(this.level == 1)
         {
            this.curTip = "1a";
            this.g.tip.gotoAndStop(this.level);
         }
         else
         {
            this.g.tip.gotoAndStop(this.level + 1);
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
         this.playSfx(this.sfx_select);
         this.mapRow = this.levelStarts[this.level][1];
         this.mapCol = this.levelStarts[this.level][0];
         this.enumerateMapCol();
         this.coins = 0;
         this.g.gotoAndStop("l" + this.level + "_" + this.mapCol + this.mapRow);
         this.inMainGame = true;
         this.focusOnGame();
         this.getGameElements();
         this.updateBars();
         this.setCurCheck(this.g.c0);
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
               if(!(Boolean(this.g["c" + _loc1_]) && !this.wonLevel))
               {
                  break;
               }
               if(!this.wonGame && this.mapCol == this.levelFinishes[this.level][4] && this.mapRow == this.levelFinishes[this.level][5] && _loc1_ == this.levelFinishes[this.level][6] && this.player.hitTestObject(this.g["c" + _loc1_]))
               {
                  this.justGotItem = false;
                  this.g["c" + _loc1_].gotoAndPlay("blip");
                  this.wonGame = true;
                  this.wonLevel = true;
                  this.invincible = true;
                  this.playSfx(this.sfx_win);
               }
               if(!this.wonGame && this.player.hitTestObject(this.g["c" + _loc1_]) && this.justGotItem)
               {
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
            if(this.getPlayerLocation() != "middle")
            {
               this.switchMap(_loc1_,false);
            }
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
               this.mapRow = this.mapEntrances[_loc3_][5];
               this.mapCol = this.mapEntrances[_loc3_][4];
               this.enumerateMapCol();
            }
            else if(this.getPlayerLocation() == "top")
            {
               --this.mapRow;
            }
            else if(this.getPlayerLocation() == "bottom")
            {
               ++this.mapRow;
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
            if(param2)
            {
               this.setCurCheck(this.g["c" + this.mapEntrances[_loc3_][6]]);
               _loc3_ = 0;
               while(_loc3_ < this.maxChecks)
               {
                  if(Boolean(this.g["c" + _loc3_]) && this.g["c" + _loc3_].currentFrame > 1)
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
                  this.delayedSpeechTimer = 0;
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
         var _loc2_:Number = NaN;
         var _loc1_:Boolean = false;
         if(this.level == 0)
         {
            return this.mapSpeeches[0][3];
         }
         if(this.level == 6)
         {
            return this.mapSpeeches[10][3];
         }
         _loc2_ = 1;
         while(_loc2_ < this.mapSpeeches.length)
         {
            if(this.level == this.mapSpeeches[_loc2_][0] && this.mapCol == this.mapSpeeches[_loc2_][1] && this.mapRow == this.mapSpeeches[_loc2_][2] && !this.mapSpeeches[_loc2_][4])
            {
               _loc1_ = true;
               break;
            }
            _loc2_++;
         }
         if(_loc1_)
         {
            this.isMapSpeech = true;
            this.mapSpeechElement = _loc2_;
            return this.mapSpeeches[_loc2_][3];
         }
         this.isMapSpeech = false;
         return 0;
      }
      
      public function initCoins() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         if(this.level > 0 && this.inMainGame && Boolean(this.coinsMc))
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
                           if(Boolean(this.g["c" + _loc2_]) && Boolean(this.coinsMc["c" + _loc1_]))
                           {
                              if(this.player.hitTestObject(this.g["c" + _loc2_]) && this.coinsMc["c" + _loc1_].hitTestObject(this.g["c" + _loc2_]) && this.coinsMc["c" + _loc1_].alpha > 0)
                              {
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
         if(this.level > 0 && this.inMainGame && Boolean(this.keysMc))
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
                  if(this.mapKeys[this.level][_loc1_][0] == this.mapCol && this.mapKeys[this.level][_loc1_][1] == this.mapRow && Boolean(this.mapKeys[this.level][_loc1_][4]))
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
                  if((this.mapKeys[this.level][_loc1_][0] != this.mapCol || this.mapKeys[this.level][_loc1_][1] != this.mapRow) && this.mapKeys[this.level][_loc1_][2] == this.mapCol && this.mapKeys[this.level][_loc1_][3] == this.mapRow && Boolean(this.mapKeys[this.level][_loc1_][4]))
                  {
                     this.walls["d" + _loc1_].gotoAndStop("open");
                  }
                  _loc2_ = 0;
                  while(_loc2_ < this.maxChecks)
                  {
                     if(Boolean(this.g["c" + _loc2_]) && Boolean(this.keysMc["k" + _loc1_]))
                     {
                        if(this.player.hitTestObject(this.g["c" + _loc2_]) && Boolean(this.keysMc["k" + _loc1_].hitTestObject(this.g["c" + _loc2_])))
                        {
                           if(this.keysMc["k" + _loc1_].alpha == 0)
                           {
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
               if(this.coins == this.levelCoins[this.level] && Boolean(this.walls.gd))
               {
                  this.walls.gd.gotoAndStop("open");
               }
               _loc1_ = 0;
               while(_loc1_ < this.mapKeys[this.level].length)
               {
                  if(this.mapKeys[this.level][_loc1_][0] == this.mapKeys[this.level][this.doorOpenCutKey][2] && this.mapKeys[this.level][_loc1_][1] == this.mapKeys[this.level][this.doorOpenCutKey][3] && Boolean(this.mapKeys[this.level][_loc1_][4]))
                  {
                     this.keysMc["k" + _loc1_].alpha = 0;
                     if(this.mapKeys[this.level][_loc1_][2] == this.mapKeys[this.level][this.doorOpenCutKey][2] && this.mapKeys[this.level][_loc1_][3] == this.mapKeys[this.level][this.doorOpenCutKey][3])
                     {
                        this.walls["d" + _loc1_].gotoAndStop("open");
                     }
                  }
                  if(this.mapKeys[this.level][_loc1_][2] == this.mapKeys[this.level][this.doorOpenCutKey][2] && this.mapKeys[this.level][_loc1_][3] == this.mapKeys[this.level][this.doorOpenCutKey][3] && Boolean(this.mapKeys[this.level][_loc1_][4]))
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
                  if(this.mapKeys[this.level][_loc1_][0] == this.levelFinishes[this.level][0] && this.mapKeys[this.level][_loc1_][1] == this.levelFinishes[this.level][1] && Boolean(this.mapKeys[this.level][_loc1_][4]))
                  {
                     this.keysMc["k" + _loc1_].alpha = 0;
                  }
                  if(this.mapKeys[this.level][_loc1_][2] == this.levelFinishes[this.level][0] && this.mapKeys[this.level][_loc1_][3] == this.levelFinishes[this.level][1] && Boolean(this.mapKeys[this.level][_loc1_][4]))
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
         if(this.level > 0 && this.inMainGame && this.mapPaint[this.level][2] && Boolean(this.g.paint))
         {
            this.g.paint.alpha = 0;
         }
      }
      
      public function getCoins() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Boolean = false;
         var _loc3_:Number = NaN;
         if(this.level > 0 && this.inMainGame && this.coinsMc && (this.player.alpha == 1 || this.playerFadingIn))
         {
            if(!(this.coins == this.levelCoins[this.level] - 1 && (this.doorOpenCutOn || this.doorOpenCutOn_gold)))
            {
               _loc1_ = 0;
               _loc1_ = 0;
               while(_loc1_ < this.mapCoins[this.level][this.mapCol_num][this.mapRow].length)
               {
                  if(Boolean(this.coinsMc["c" + _loc1_].hit.hitTestObject(this.player)) && !this.mapCoins[this.level][this.mapCol_num][this.mapRow][_loc1_])
                  {
                     this.mapCoins[this.level][this.mapCol_num][this.mapRow][_loc1_] = true;
                     this.mapCoins_temp[this.level][this.mapCol_num][this.mapRow][_loc1_] = true;
                     this.coinsMc["c" + _loc1_].alpha -= this.itemFade;
                     ++this.coins;
                     this.updateBars();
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
         if(this.level > 0 && this.inMainGame && Boolean(this.keysMc))
         {
            _loc1_ = 0;
            _loc1_ = 0;
            while(_loc1_ < this.mapKeys[this.level].length)
            {
               if(this.mapKeys[this.level][_loc1_][0] == this.mapCol && this.mapKeys[this.level][_loc1_][1] == this.mapRow)
               {
                  if(Boolean(this.keysMc["k" + _loc1_].hit.hitTestObject(this.player)) && !this.mapKeys[this.level][_loc1_][4])
                  {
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
            if(Boolean(this.g.paint.hitTestObject(this.player)) && this.g.paint.alpha == 1)
            {
               this.mapPaint[this.level][2] = true;
               this.g.paint.alpha -= this.itemFade;
               this.playerColor = this.mapPaint[this.level][3];
               this.showSpeech(this.mapPaint[this.level][4]);
               this.player.gotoAndStop(this.playerColor);
               this.player2.gotoAndStop(this.playerColor);
               this.player3.gotoAndStop(this.playerColor);
               this.player4.gotoAndStop(this.playerColor);
               this.playSfx(this.sfx_paint);
               this.saveGame();
            }
         }
      }
      
      public function resetCoins() : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc1_:Boolean = false;
         if(this.level > 0 && this.inMainGame)
         {
            _loc2_ = 0;
            while(_loc2_ < this.mapCoins_temp.length)
            {
               _loc3_ = 0;
               while(_loc3_ < this.mapCoins_temp[_loc2_].length)
               {
                  _loc4_ = 0;
                  while(_loc4_ < this.mapCoins_temp[_loc2_][_loc3_].length)
                  {
                     _loc5_ = 0;
                     while(_loc5_ < this.mapCoins_temp[_loc2_][_loc3_][_loc4_].length)
                     {
                        if(this.mapCoins_temp[_loc2_][_loc3_][_loc4_][_loc5_])
                        {
                           _loc1_ = false;
                           _loc6_ = 0;
                           while(_loc6_ < this.maxChecks)
                           {
                              if(this.coinsMc["c" + _loc5_])
                              {
                                 if(this.g["c" + _loc6_])
                                 {
                                    if(this.g["c" + _loc6_].hitTestObject(this.coinsMc["c" + _loc5_]))
                                    {
                                       _loc1_ = true;
                                       this.coinsMc["c" + _loc5_].alpha = 0;
                                       if(this.mapCoins_temp[_loc2_][_loc3_][_loc4_][_loc5_])
                                       {
                                          this.mapCoins[_loc2_][_loc3_][_loc4_][_loc5_] = true;
                                       }
                                       this.mapCoins_temp[_loc2_][_loc3_][_loc4_][_loc5_] = false;
                                    }
                                 }
                              }
                              _loc6_++;
                           }
                           if(!_loc1_)
                           {
                              this.mapCoins[_loc2_][_loc3_][_loc4_][_loc5_] = false;
                              --this.coins;
                           }
                        }
                        _loc5_++;
                     }
                     _loc4_++;
                  }
                  _loc3_++;
               }
               _loc2_++;
            }
         }
         this.updateBars();
         this.initCoins();
         this.resetCoinsCollected();
      }
      
      public function resetKeys() : void
      {
         var _loc1_:Number = NaN;
         if(this.level > 0 && this.inMainGame)
         {
            _loc1_ = 0;
            while(_loc1_ < this.mapKeys[this.level].length)
            {
               if(this.mapKeys_temp[this.level][_loc1_][4])
               {
                  this.mapKeys[this.level][_loc1_][4] = false;
                  this.mapKeys_temp[this.level][_loc1_][4] = false;
               }
               _loc1_++;
            }
         }
         this.initKeys();
         this.resetKeysCollected();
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
                  if((this.mapCoins[this.level][this.mapCol_num][this.mapRow][_loc1_] || (this.doorOpenCutOn || this.doorOpenCutOn_gold)) && this.coinsMc["c" + _loc1_] && this.coinsMc["c" + _loc1_].alpha > 0 && this.coinsMc["c" + _loc1_].alpha < 1)
                  {
                     this.coinsMc["c" + _loc1_].alpha -= this.itemFade;
                     if(this.coinsMc["c" + _loc1_].alpha < 0)
                     {
                        this.coinsMc["c" + _loc1_].alpha = 0;
                     }
                  }
                  else if(!this.mapCoins[this.level][this.mapCol_num][this.mapRow][_loc1_] && !this.doorOpenCutOn && !this.doorOpenCutOn_gold && this.coinsMc["c" + _loc1_] && this.coinsMc["c" + _loc1_].alpha < 1)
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
      
      public function copyArray(param1:Number, param2:Array) : Array
      {
         var _loc3_:Number = 0;
         var _loc4_:Number = 0;
         var _loc5_:Number = 0;
         var _loc6_:Number = 0;
         var _loc7_:Array = new Array();
         if(param1 == 2)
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
            this.mapCol_num = 0;
         }
         else if(this.mapCol == "B")
         {
            this.mapCol_num = 1;
         }
         else if(this.mapCol == "C")
         {
            this.mapCol_num = 2;
         }
         else if(this.mapCol == "D")
         {
            this.mapCol_num = 3;
         }
         else if(this.mapCol == "E")
         {
            this.mapCol_num = 4;
         }
         else if(this.mapCol == "F")
         {
            this.mapCol_num = 5;
         }
         else if(this.mapCol == "G")
         {
            this.mapCol_num = 6;
         }
         else if(this.mapCol == "H")
         {
            this.mapCol_num = 7;
         }
         else if(this.mapCol == "I")
         {
            this.mapCol_num = 8;
         }
         else if(this.mapCol == "J")
         {
            this.mapCol_num = 9;
         }
         else if(this.mapCol == "K")
         {
            this.mapCol_num = 10;
         }
         else if(this.mapCol == "L")
         {
            this.mapCol_num = 11;
         }
         else if(this.mapCol == "M")
         {
            this.mapCol_num = 12;
         }
         else if(this.mapCol == "N")
         {
            this.mapCol_num = 13;
         }
         else if(this.mapCol == "O")
         {
            this.mapCol_num = 14;
         }
         else if(this.mapCol == "P")
         {
            this.mapCol_num = 15;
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
               --this.doorOpenCutTimer;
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
               --this.doorOpenCutTimer;
            }
         }
      }
      
      public function countCoins(param1:Number) : Number
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc2_:Number = 0;
         var _loc3_:Number = 0;
         while(_loc3_ < this.mapCoins[param1].length)
         {
            _loc4_ = 0;
            while(_loc4_ < this.mapCoins[param1][_loc3_].length)
            {
               _loc5_ = 0;
               while(_loc5_ < this.mapCoins[param1][_loc3_][_loc4_].length)
               {
                  _loc2_++;
                  _loc5_++;
               }
               _loc4_++;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function hitEnemies() : void
      {
         if(this.moveReady && !this.invincible)
         {
            if(this.enemies.hitTestPoint(this.player.x,this.player.y,true))
            {
               this.die();
            }
            else if(this.enemies.hitTestPoint(this.player.x + this.player.width / this.enemyTolerance,this.player.y,true))
            {
               this.die();
            }
            else if(this.enemies.hitTestPoint(this.player.x - this.player.width / this.enemyTolerance,this.player.y,true))
            {
               this.die();
            }
            else if(this.enemies.hitTestPoint(this.player.x,this.player.y - this.player.height / this.enemyTolerance,true))
            {
               this.die();
            }
            else if(this.enemies.hitTestPoint(this.player.x,this.player.y + this.player.height / this.enemyTolerance,true))
            {
               this.die();
            }
            else if(this.enemies.hitTestPoint(this.player.x + this.player.width / this.enemyTolerance,this.player.y + this.player.height / this.enemyTolerance,true))
            {
               this.die();
            }
            else if(this.enemies.hitTestPoint(this.player.x - this.player.width / this.enemyTolerance,this.player.y + this.player.height / this.enemyTolerance,true))
            {
               this.die();
            }
            else if(this.enemies.hitTestPoint(this.player.x + this.player.width / this.enemyTolerance,this.player.y - this.player.height / this.enemyTolerance,true))
            {
               this.die();
            }
            else if(this.enemies.hitTestPoint(this.player.x - this.player.width / this.enemyTolerance,this.player.y - this.player.height / this.enemyTolerance,true))
            {
               this.die();
            }
         }
      }
      
      public function getWallTiles(param1:MovieClip = null) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         _loc2_ = 0;
         while(_loc2_ < this.mapKeys[this.level].length)
         {
            if(this.mapKeys[this.level][_loc2_][2] == this.mapCol && this.mapKeys[this.level][_loc2_][3] == this.mapRow && Boolean(this.mapKeys[this.level][_loc2_][4]))
            {
               this.walls["d" + _loc2_].gotoAndStop("open");
            }
            _loc2_++;
         }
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
         this.pR = Math.floor((this.player.x + this.playerSizeWalls / 2 - this.speed) / this.tileSize);
         this.pL = Math.floor((this.player.x - this.playerSizeWalls / 2 + this.speed - 1) / this.tileSize);
         this.pTps = Math.floor((this.player.y - this.playerSizeWalls / 2 - 1) / this.tileSize);
         this.pBps = Math.floor((this.player.y + this.playerSizeWalls / 2) / this.tileSize);
         this.pRps = Math.floor((this.player.x + this.playerSizeWalls / 2) / this.tileSize);
         this.pLps = Math.floor((this.player.x - this.playerSizeWalls / 2 - 1) / this.tileSize);
         this.pTms = Math.floor((this.player.y - this.playerSizeWalls / 2 + this.speed * 2 - 1) / this.tileSize);
         this.pBms = Math.floor((this.player.y + this.playerSizeWalls / 2 - this.speed * 2) / this.tileSize);
         this.pRms = Math.floor((this.player.x + this.playerSizeWalls / 2 - this.speed * 2) / this.tileSize);
         this.pLms = Math.floor((this.player.x - this.playerSizeWalls / 2 + this.speed * 2 - 1) / this.tileSize);
         this.pTms2 = Math.floor((this.player.y - this.playerSizeWalls / 2 + this.speed * 5 - 1) / this.tileSize);
         this.pBms2 = Math.floor((this.player.y + this.playerSizeWalls / 2 - this.speed * 5) / this.tileSize);
         this.pRms2 = Math.floor((this.player.x + this.playerSizeWalls / 2 - this.speed * 5) / this.tileSize);
         this.pLms2 = Math.floor((this.player.x - this.playerSizeWalls / 2 + this.speed * 5 - 1) / this.tileSize);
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
      
      public function movement() : void
      {
         if(this.moveReady && this.inMainGame)
         {
            this.skipFirstMove = false;
            this.getAbleMove();
            if((this.keyboard[Keyboard.UP] || this.keyboard[87]) && (this.keyboard[Keyboard.RIGHT] || this.keyboard[68]) && this.aTR && !this.jBL && !((Boolean(this.keyboard[Keyboard.LEFT]) || Boolean(this.keyboard[65]) || (Boolean(this.keyboard[Keyboard.DOWN]) || Boolean(this.keyboard[83]))) && (!this.aB || !this.aL)))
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
                  ++this.player.y;
                  ++this.speechMc.y;
                  --this.player.x;
                  --this.speechMc.x;
                  this.getAbleMove();
               }
               --this.player.y;
               --this.speechMc.y;
               this.getAbleMove();
               if(this.aT)
               {
                  this.skipFirstMove = true;
               }
               ++this.player.x;
               ++this.speechMc.x;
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
                     ++this.player.y;
                     ++this.speechMc.y;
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
                     --this.player.x;
                     --this.speechMc.x;
                     this.getAbleMove();
                  }
               }
               if(this.wallTiles[this.pT][this.pRps] == 1)
               {
                  while(this.wallTiles[this.pT][this.pRps] == 1)
                  {
                     --this.player.x;
                     --this.speechMc.x;
                     this.getAbleMove();
                  }
                  ++this.player.x;
                  ++this.speechMc.x;
               }
               else if(this.wallTiles[this.pT][this.pLps] == 1)
               {
                  while(this.wallTiles[this.pT][this.pLps] == 1)
                  {
                     ++this.player.x;
                     ++this.speechMc.x;
                     this.getAbleMove();
                  }
                  --this.player.x;
                  --this.speechMc.x;
               }
               if(this.wallTiles[this.pTps][this.pR] == 1)
               {
                  while(this.wallTiles[this.pTps][this.pR] == 1)
                  {
                     ++this.player.y;
                     ++this.speechMc.y;
                     this.getAbleMove();
                  }
                  --this.player.y;
                  --this.speechMc.y;
               }
               else if(this.wallTiles[this.pBps][this.pR] == 1)
               {
                  while(this.wallTiles[this.pBps][this.pR] == 1)
                  {
                     --this.player.y;
                     --this.speechMc.y;
                     this.getAbleMove();
                  }
                  ++this.player.y;
                  ++this.speechMc.y;
               }
            }
            else if((this.keyboard[Keyboard.UP] || this.keyboard[87]) && (this.keyboard[Keyboard.LEFT] || this.keyboard[65]) && this.aTL && !this.jBR && !((Boolean(this.keyboard[Keyboard.RIGHT]) || Boolean(this.keyboard[68]) || (Boolean(this.keyboard[Keyboard.DOWN]) || Boolean(this.keyboard[83]))) && (!this.aB || !this.aR)))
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
                  ++this.player.y;
                  ++this.speechMc.y;
                  ++this.player.x;
                  ++this.speechMc.x;
                  this.getAbleMove();
               }
               --this.player.y;
               --this.speechMc.y;
               this.getAbleMove();
               if(this.aT)
               {
                  this.skipFirstMove = true;
               }
               --this.player.x;
               --this.speechMc.x;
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
                     ++this.player.y;
                     ++this.speechMc.y;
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
                     ++this.player.x;
                     ++this.speechMc.x;
                     this.getAbleMove();
                  }
               }
               if(this.wallTiles[this.pT][this.pRps] == 1)
               {
                  while(this.wallTiles[this.pT][this.pRps] == 1)
                  {
                     --this.player.x;
                     --this.speechMc.x;
                     this.getAbleMove();
                  }
                  ++this.player.x;
                  ++this.speechMc.x;
               }
               else if(this.wallTiles[this.pT][this.pLps] == 1)
               {
                  while(this.wallTiles[this.pT][this.pLps] == 1)
                  {
                     ++this.player.x;
                     ++this.speechMc.x;
                     this.getAbleMove();
                  }
                  --this.player.x;
                  --this.speechMc.x;
               }
               if(this.wallTiles[this.pTps][this.pL] == 1)
               {
                  while(this.wallTiles[this.pTps][this.pL] == 1)
                  {
                     ++this.player.y;
                     ++this.speechMc.y;
                     this.getAbleMove();
                  }
                  --this.player.y;
                  --this.speechMc.y;
               }
               else if(this.wallTiles[this.pBps][this.pL] == 1)
               {
                  while(this.wallTiles[this.pBps][this.pL] == 1)
                  {
                     --this.player.y;
                     --this.speechMc.y;
                     this.getAbleMove();
                  }
                  ++this.player.y;
                  ++this.speechMc.y;
               }
            }
            else if((this.keyboard[Keyboard.DOWN] || this.keyboard[83]) && (this.keyboard[Keyboard.RIGHT] || this.keyboard[68]) && this.aBR && !this.jTL && !((Boolean(this.keyboard[Keyboard.LEFT]) || Boolean(this.keyboard[65]) || (Boolean(this.keyboard[Keyboard.UP]) || Boolean(this.keyboard[87]))) && (!this.aT || !this.aL)))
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
                  --this.player.y;
                  --this.speechMc.y;
                  --this.player.x;
                  --this.speechMc.x;
                  this.getAbleMove();
               }
               ++this.player.y;
               ++this.speechMc.y;
               this.getAbleMove();
               if(this.aB)
               {
                  this.skipFirstMove = true;
               }
               ++this.player.x;
               ++this.speechMc.x;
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
                     --this.player.y;
                     --this.speechMc.y;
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
                     --this.player.x;
                     --this.speechMc.x;
                     this.getAbleMove();
                  }
               }
               if(this.wallTiles[this.pB][this.pRps] == 1)
               {
                  while(this.wallTiles[this.pB][this.pRps] == 1)
                  {
                     --this.player.x;
                     --this.speechMc.x;
                     this.getAbleMove();
                  }
                  ++this.player.x;
                  ++this.speechMc.x;
               }
               else if(this.wallTiles[this.pB][this.pLps] == 1)
               {
                  while(this.wallTiles[this.pB][this.pLps] == 1)
                  {
                     ++this.player.x;
                     ++this.speechMc.x;
                     this.getAbleMove();
                  }
                  --this.player.x;
                  --this.speechMc.x;
               }
               if(this.wallTiles[this.pTps][this.pR] == 1)
               {
                  while(this.wallTiles[this.pTps][this.pR] == 1)
                  {
                     ++this.player.y;
                     ++this.speechMc.y;
                     this.getAbleMove();
                  }
                  --this.player.y;
                  --this.speechMc.y;
               }
               else if(this.wallTiles[this.pBps][this.pR] == 1)
               {
                  while(this.wallTiles[this.pBps][this.pR] == 1)
                  {
                     --this.player.y;
                     --this.speechMc.y;
                     this.getAbleMove();
                  }
                  ++this.player.y;
                  ++this.speechMc.y;
               }
            }
            else if((this.keyboard[Keyboard.DOWN] || this.keyboard[83]) && (this.keyboard[Keyboard.LEFT] || this.keyboard[65]) && this.aBL && !this.jTR && !((Boolean(this.keyboard[Keyboard.RIGHT]) || Boolean(this.keyboard[68]) || (Boolean(this.keyboard[Keyboard.UP]) || Boolean(this.keyboard[87]))) && (!this.aT || !this.aR)))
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
                  --this.player.y;
                  --this.speechMc.y;
                  ++this.player.x;
                  ++this.speechMc.x;
                  this.getAbleMove();
               }
               ++this.player.y;
               ++this.speechMc.y;
               this.getAbleMove();
               if(this.aB)
               {
                  this.skipFirstMove = true;
               }
               --this.player.x;
               --this.speechMc.x;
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
                     --this.player.y;
                     --this.speechMc.y;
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
                     ++this.player.x;
                     ++this.speechMc.x;
                     this.getAbleMove();
                  }
               }
               if(this.wallTiles[this.pB][this.pRps] == 1)
               {
                  while(this.wallTiles[this.pB][this.pRps] == 1)
                  {
                     --this.player.x;
                     --this.speechMc.x;
                     this.getAbleMove();
                  }
                  ++this.player.x;
                  ++this.speechMc.x;
               }
               else if(this.wallTiles[this.pB][this.pLps] == 1)
               {
                  while(this.wallTiles[this.pB][this.pLps] == 1)
                  {
                     ++this.player.x;
                     ++this.speechMc.x;
                     this.getAbleMove();
                  }
                  --this.player.x;
                  --this.speechMc.x;
               }
               if(this.wallTiles[this.pTps][this.pL] == 1)
               {
                  while(this.wallTiles[this.pTps][this.pL] == 1)
                  {
                     ++this.player.y;
                     ++this.speechMc.y;
                     this.getAbleMove();
                  }
                  --this.player.y;
                  --this.speechMc.y;
               }
               else if(this.wallTiles[this.pBps][this.pL] == 1)
               {
                  while(this.wallTiles[this.pBps][this.pL] == 1)
                  {
                     --this.player.y;
                     --this.speechMc.y;
                     this.getAbleMove();
                  }
                  ++this.player.y;
                  ++this.speechMc.y;
               }
            }
            else if((Boolean(this.keyboard[Keyboard.UP]) || Boolean(this.keyboard[87])) && this.aT)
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
                  ++this.player.y;
                  ++this.speechMc.y;
                  this.getAbleMove();
               }
               --this.player.y;
               --this.speechMc.y;
               this.getAbleMove();
               if(this.aT)
               {
                  ++this.player.y;
                  ++this.speechMc.y;
               }
               if(this.wallTiles[this.pT][this.pRps] == 1)
               {
                  while(this.wallTiles[this.pT][this.pRps] == 1)
                  {
                     --this.player.x;
                     --this.speechMc.x;
                     this.getAbleMove();
                  }
                  ++this.player.x;
                  ++this.speechMc.x;
               }
               else if(this.wallTiles[this.pT][this.pLps] == 1)
               {
                  while(this.wallTiles[this.pT][this.pLps] == 1)
                  {
                     ++this.player.x;
                     ++this.speechMc.x;
                     this.getAbleMove();
                  }
                  --this.player.x;
                  --this.speechMc.x;
               }
            }
            else if((this.keyboard[Keyboard.DOWN] || this.keyboard[83]) && this.aB && !((Boolean(this.keyboard[Keyboard.UP]) || Boolean(this.keyboard[87])) && !this.aT))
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
                  --this.player.y;
                  --this.speechMc.y;
                  this.getAbleMove();
               }
               ++this.player.y;
               ++this.speechMc.y;
               this.getAbleMove();
               if(this.aB)
               {
                  --this.player.y;
                  --this.speechMc.y;
               }
               if(this.wallTiles[this.pB][this.pRps] == 1)
               {
                  while(this.wallTiles[this.pB][this.pRps] == 1)
                  {
                     --this.player.x;
                     --this.speechMc.x;
                     this.getAbleMove();
                  }
                  ++this.player.x;
                  ++this.speechMc.x;
               }
               else if(this.wallTiles[this.pB][this.pLps] == 1)
               {
                  while(this.wallTiles[this.pB][this.pLps] == 1)
                  {
                     ++this.player.x;
                     ++this.speechMc.x;
                     this.getAbleMove();
                  }
                  --this.player.x;
                  --this.speechMc.x;
               }
            }
            else if((Boolean(this.keyboard[Keyboard.RIGHT]) || Boolean(this.keyboard[68])) && this.aR)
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
                  --this.player.x;
                  --this.speechMc.x;
                  this.getAbleMove();
               }
               ++this.player.x;
               ++this.speechMc.x;
               this.getAbleMove();
               if(this.aR)
               {
                  --this.player.x;
                  --this.speechMc.x;
               }
               if(this.wallTiles[this.pTps][this.pR] == 1)
               {
                  while(this.wallTiles[this.pTps][this.pR] == 1)
                  {
                     ++this.player.y;
                     ++this.speechMc.y;
                     this.getAbleMove();
                  }
                  --this.player.y;
                  --this.speechMc.y;
               }
               else if(this.wallTiles[this.pBps][this.pR] == 1)
               {
                  while(this.wallTiles[this.pBps][this.pR] == 1)
                  {
                     --this.player.y;
                     --this.speechMc.y;
                     this.getAbleMove();
                  }
                  ++this.player.y;
                  ++this.speechMc.y;
               }
            }
            else if((this.keyboard[Keyboard.LEFT] || this.keyboard[65]) && this.aL && !((Boolean(this.keyboard[Keyboard.RIGHT]) || Boolean(this.keyboard[68])) && !this.aR))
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
                  ++this.player.x;
                  ++this.speechMc.x;
                  this.getAbleMove();
               }
               --this.player.x;
               --this.speechMc.x;
               this.getAbleMove();
               if(this.aL)
               {
                  ++this.player.x;
                  ++this.speechMc.x;
               }
               if(this.wallTiles[this.pTps][this.pL] == 1)
               {
                  while(this.wallTiles[this.pTps][this.pL] == 1)
                  {
                     ++this.player.y;
                     ++this.speechMc.y;
                     this.getAbleMove();
                  }
                  --this.player.y;
                  --this.speechMc.y;
               }
               else if(this.wallTiles[this.pBps][this.pL] == 1)
               {
                  while(this.wallTiles[this.pBps][this.pL] == 1)
                  {
                     --this.player.y;
                     --this.speechMc.y;
                     this.getAbleMove();
                  }
                  ++this.player.y;
                  ++this.speechMc.y;
               }
            }
            else if(Boolean(this.keyboard[Keyboard.UP]) || Boolean(this.keyboard[87]))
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
            else if((Boolean(this.keyboard[Keyboard.DOWN]) || Boolean(this.keyboard[83])) && !((Boolean(this.keyboard[Keyboard.UP]) || Boolean(this.keyboard[87])) && !this.aT))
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
            else if(Boolean(this.keyboard[Keyboard.RIGHT]) || Boolean(this.keyboard[68]))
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
            else if((Boolean(this.keyboard[Keyboard.LEFT]) || Boolean(this.keyboard[65])) && !((Boolean(this.keyboard[Keyboard.RIGHT]) || Boolean(this.keyboard[68])) && !this.aR))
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
                  ++this.player.y;
                  ++this.speechMc.y;
               }
               --this.player.y;
               --this.speechMc.y;
            }
            if(this.getPlayerLocation() == "bottom")
            {
               while(this.getPlayerLocation() == "bottom")
               {
                  --this.player.y;
                  --this.speechMc.y;
               }
               ++this.player.y;
               ++this.speechMc.y;
            }
            if(this.getPlayerLocation() == "right")
            {
               while(this.getPlayerLocation() == "right")
               {
                  --this.player.x;
                  --this.speechMc.x;
               }
               ++this.player.x;
               ++this.speechMc.x;
            }
            if(this.getPlayerLocation() == "left")
            {
               while(this.getPlayerLocation() == "left")
               {
                  ++this.player.x;
                  ++this.speechMc.x;
               }
               --this.player.x;
               --this.speechMc.x;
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
         if((Boolean(this.keyboard[27]) || Boolean(this.keyboard[77]) || Boolean(this.keyboard[80])) && this.menuHotkeyDelay <= 0)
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
         else if(!(Boolean(this.keyboard[27]) || Boolean(this.keyboard[77]) || Boolean(this.keyboard[80])))
         {
            this.menuHotkeyDelay = 0;
         }
         if(this.menuHotkeyDelay > 0)
         {
            --this.menuHotkeyDelay;
         }
      }
      
      public function advanceTips() : void
      {
         if(this.level == 1)
         {
            if(this.curTip == "1a")
            {
               if(Boolean(this.keyboard[Keyboard.SPACE]) && Boolean(this.g.tip) && this.skipTipDelay <= 0)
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
               }
               else if(!this.keyboard[Keyboard.SPACE])
               {
                  this.skipTipDelay = 0;
               }
            }
            else if(this.curTip == "1b")
            {
               if(Boolean(this.keyboard[Keyboard.SPACE]) && Boolean(this.g.tip) && this.skipTipDelay <= 0)
               {
                  this.curTip = null;
                  this.startLevel();
               }
               else if(!this.keyboard[Keyboard.SPACE])
               {
                  this.skipTipDelay = 0;
               }
            }
            if(this.skipTipDelay > 0)
            {
               --this.skipTipDelay;
            }
         }
         else if(Boolean(this.keyboard[Keyboard.SPACE]) && Boolean(this.g.tip))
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
         this.bars.returnToMainMenuButton.buttonMode = true;
         this.bars.returnToMainMenuButton.gotoAndStop(1);
         this.bars.returnToMainMenuButton.addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
         this.bars.returnToMainMenuButton.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
         this.bars.returnToMainMenuButton.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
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
         this.bars.toggleSpeechBubblesButton.buttonMode = true;
         this.bars.toggleSpeechBubblesButton.addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
         this.bars.toggleSpeechBubblesButton.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
         this.bars.toggleSpeechBubblesButton.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
         if(this.speechBubblesOn)
         {
            this.bars.toggleSpeechBubblesButton.gotoAndStop(1);
         }
         else
         {
            this.bars.toggleSpeechBubblesButton.gotoAndStop(3);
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
         this.bars.changePlayerColorButton.buttonMode = true;
         this.bars.changePlayerColorButton.gotoAndStop(1);
         this.bars.changePlayerColorButton.addEventListener(MouseEvent.CLICK,this.buttonClick_menu);
         this.bars.changePlayerColorButton.addEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
         this.bars.changePlayerColorButton.addEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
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
               this.playerColor = 1;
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
               this.playerColor = 1;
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
               this.playerColor = 2;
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
               this.playerColor = 3;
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
               this.playerColor = 4;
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
               this.playerColor = 5;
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
               this.playerColor = 6;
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
            if(Boolean(this.mapPaint[1][2]) && this.playerColor != 2)
            {
               this.bars.colorChoices.color2.buttonMode = false;
               this.bars.colorChoices.color2.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices.color2.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices.color2.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            }
            if(Boolean(this.mapPaint[2][2]) && this.playerColor != 3)
            {
               this.bars.colorChoices.color3.buttonMode = false;
               this.bars.colorChoices.color3.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices.color3.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices.color3.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            }
            if(Boolean(this.mapPaint[3][2]) && this.playerColor != 4)
            {
               this.bars.colorChoices.color4.buttonMode = false;
               this.bars.colorChoices.color4.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices.color4.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices.color4.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            }
            if(Boolean(this.mapPaint[4][2]) && this.playerColor != 5)
            {
               this.bars.colorChoices.color5.buttonMode = false;
               this.bars.colorChoices.color5.removeEventListener(MouseEvent.CLICK,this.buttonClick_menu);
               this.bars.colorChoices.color5.removeEventListener(MouseEvent.ROLL_OVER,this.buttonHover_menu);
               this.bars.colorChoices.color5.removeEventListener(MouseEvent.ROLL_OUT,this.buttonLeave_menu);
            }
            if(Boolean(this.mapPaint[5][2]) && this.playerColor != 6)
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
            this.deaths = 0;
            this.level = 0;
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
            this.finalCutscene_timer = 0;
            this.finalCutscene_paused = false;
            this.wonGame = false;
            this.initMainMenu();
         }
         this.gameUnpause();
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
         this.playerAtCheck(false);
         this.initEnemiesStop();
         this.screenWipe();
         this.getWallTiles();
         this.showSpeech(this.getMapSpeech());
      }
      
      public function resetArrays() : void
      {
         this.mapCoins = null;
         this.mapKeys = null;
         this.mapSpeeches = null;
         this.mapsDiscovered = null;
         this.mapCoins = this.copyArray(4,this.mapCoins_reset);
         this.mapKeys = this.copyArray(3,this.mapKeys_reset);
         this.mapSpeeches = this.copyArray(2,this.mapSpeeches_reset);
         this.mapsDiscovered = new Array();
         this.coins = 0;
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
         this.level = this.saveDataObject.data.level;
         this.coins = this.saveDataObject.data.coins;
         this.curCheck_num = this.saveDataObject.data.curCheck_num;
         this.curCheck_mapRow = this.saveDataObject.data.curCheck_mapRow;
         this.curCheck_mapCol = this.saveDataObject.data.curCheck_mapCol;
         this.deaths = this.saveDataObject.data.deaths;
         this.mapRow = this.saveDataObject.data.mapRow;
         this.mapCol = this.saveDataObject.data.mapCol;
         this.playerColor = this.saveDataObject.data.playerColor;
         this.inMainGame = this.saveDataObject.data.inMainGame;
         this.mute_sfx = this.saveDataObject.data.mute_sfx;
         this.mute_music = this.saveDataObject.data.mute_music;
         this.curQuality = this.saveDataObject.data.curQuality;
         this.autoSavingOn = this.saveDataObject.data.autoSavingOn;
         this.speechBubblesOn = this.saveDataObject.data.speechBubblesOn;
         this.motionTrailsOn = this.saveDataObject.data.motionTrailsOn;
         this.dontShowGoldCutAgain = this.saveDataObject.data.dontShowGoldCutAgain;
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
               if(this.mapKeys[this.level][_loc1_][2] == this.mapCol && this.mapKeys[this.level][_loc1_][3] == this.mapRow && Boolean(this.mapKeys[this.level][_loc1_][4]))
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
      
      public function toggleInvincibilityCheat() : void
      {
         if(this.keyboard[73])
         {
            this.invincible = true;
         }
         if(this.keyboard[85])
         {
            this.invincible = false;
         }
      }
      
      public function noWallsCheat() : void
      {
         var _loc2_:Number = NaN;
         var _loc1_:Number = 0;
         while(_loc1_ < this.tilesVer)
         {
            this.wallTiles[_loc1_] = new Array();
            _loc2_ = 0;
            while(_loc2_ < this.tilesHor)
            {
               this.wallTiles[_loc1_][_loc2_] = 0;
               _loc2_++;
            }
            _loc1_++;
         }
      }
      
      public function finalCutscene() : void
      {
         if(this.g.startCut && this.player.hitTestObject(this.g.startCut) && !this.finalCutsceneOn)
         {
            this.finalCutsceneOn = true;
            this.finalCutscene_paused = false;
            this.finalCutscene_timer = 2;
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
               ++this.finalCutscene_timer;
            }
            if(this.g.leaveCut && this.player.hitTestObject(this.g.leaveCut) && this.finalCutscene_paused)
            {
               this.finalCutscene_paused = false;
               this.enemies.gotoAndPlay("leave");
               this.enemies2.gotoAndPlay("leave");
               this.enemies3.gotoAndPlay("leave");
               this.enemies4.gotoAndPlay("leave");
               this.finalCutscene_timer = 1806;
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
               this.level = 6;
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
         this.scoreToSend = 1234567;
         this.scoreSent = false;
      }
      
      public function handleLoadError(param1:IOErrorEvent) : void
      {
      }
      
      internal function frame1() : *
      {
         this.keyboard = new Array();
         this.moveReady = false;
         this.gamePaused = false;
         this.speed = 4;
         this.playerSizeWalls = 25;
         this.enemyTolerance = 2.5;
         this.dieFadeSpeed = 0.05;
         this.mute_sfx = false;
         this.mute_music = false;
         this.curQuality = "high";
         this.autoSavingOn = true;
         this.speechBubblesOn = true;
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
         this.itemFade = 0.2;
         this.playerResetFade1 = 0.05;
         this.playerResetFade2 = 1.5;
         this.justFinishedGoldCut = false;
         this.dontShowGoldCutAgain = false;
         this.speechShadow = 2.5;
         this.deaths = 0;
         this.level = 0;
         this.coins = 0;
         this.wonLevel = false;
         this.wonLevelTimer_total = 30 * 4;
         this.speechOn = false;
         this.speechTimer_total = 30 * 2.5;
         this.speechTimer_min = 30;
         this.speechTimer = 0;
         this.speechTimer_showAfterDie = 30 * 1;
         this.speechAlpha = 0.7;
         this.delayedSpeechOn = false;
         this.delayedSpeechTimer_total = 30 * 0.75;
         this.shadow1 = 0.5;
         this.shadow2 = 0.3;
         this.shadow3 = 0.1;
         this.maxChecks = 20;
         this.maxDoors = 20;
         this.mapLeft = 13 + 11;
         this.mapRight = 888 - 11;
         this.mapTop = 50 + 11;
         this.mapBottom = 550 - 11;
         this.justDied = false;
         this.justSwitchedMapWithCheck = false;
         this.inMainGame = true;
         this.doorOpenCutOn = false;
         this.doorOpenCutOn_gold = false;
         this.doorOpenCutTimer = 0;
         this.doorOpenCutTimer_total = 70;
         this.playerColor = 1;
         this.justGotItem = false;
         this.mapsDiscovered = new Array();
         this.tileSize = 25;
         this.halfTile = this.tileSize / 2;
         this.tilesHor = 36;
         this.tilesVer = 24;
         this.menuHotkeyDelay = 0;
         this.menuHotkeyDelay_total = 30;
         this.skipTipDelay = 0;
         this.skipTipDelay_total = 30;
         this.saveDataObject = SharedObject.getLocal("TWHG3");
         this.justLoaded = false;
         this.gotSaveData = false;
         this.doorOpenFrame = 40;
         this.justPlayedSfx = false;
         this.playerFadingIn = false;
         this.finalCutsceneOn = false;
         this.finalCutscene_timer = 0;
         this.finalCutscene_paused = false;
         this.wonGame = false;
         this.wonGameFadeSpeed = 0.02;
         if(this.saveDataObject.data.level > 0)
         {
            this.gotSaveData = true;
         }
         this.scriptRequest = new URLRequest("http://www.snubbyland.com/highscores_theWorldsHardestGame3.php");
         this.scriptLoader = new URLLoader();
         this.scriptVars = new URLVariables();
         this.nameToSend = "placeholder123";
         this.scoreToSend = 1234567;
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
         if(this.gotSaveData)
         {
            this.mapPaint = new Array([],["B",2,this.saveDataObject.data.mapPaint[1][2],2,11],["C",1,this.saveDataObject.data.mapPaint[2][2],3,41],["C",3,this.saveDataObject.data.mapPaint[3][2],4,42],["A",2,this.saveDataObject.data.mapPaint[4][2],5,43],["B",2,this.saveDataObject.data.mapPaint[5][2],6,44]);
         }
         else
         {
            this.mapPaint = new Array([],["B",2,false,2,11],["C",1,false,3,41],["C",3,false,4,42],["A",2,false,5,43],["B",2,false,6,44]);
         }
         this.mapSpeeches = new Array([0,"",0,1,2,13],[1,"A",2,6,false],[1,"B",2,7,false],[1,"C",2,8,false],[2,"B",2,45,false],[3,"B",2,47,false],[4,"B",1,49,false],[5,"A",4,51,false],[5,"D",3,74,false],[5,"A",2,75,false],[5,"A",1,76,false],[5,"A",3,77,false],[6,"",0,40,false]);
         this.mapSpeeches_reset = this.copyArray(2,this.mapSpeeches);
         this.deathSpeeches = new Array([50,52],[100,53],[500,54],[1000,55],[5000,56],[10000,57],[50000,58],[100000,59],[999999999,1]);
         this.randomDeathsSpeechInterval = 10;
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
         this.creditsTimer_total = 30 * 3.5;
         this.creditsTimer = this.creditsTimer_total;
         this.creditsFade = 0.1;
         this.creditsFadeIn = false;
         this.creditsFadeOut = false;
         this.creditsAlpha = 0.7;
         this.url_snubbyLand = new URLRequest("http://snubbyland.com");
         this.url_music = new URLRequest("https://snayk.bandcamp.com/album/gore-wing");
         this.url_sponsor = new URLRequest("http://addictinggames.com");
         this.url_highscores = new URLRequest("http://www.snubbyland.com/highscores_theWorldsHardestGame3.php");
         this.initMainMenu();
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


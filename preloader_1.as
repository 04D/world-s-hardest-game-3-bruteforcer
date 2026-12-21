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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol26")]
   public dynamic class preloader_1 extends MovieClip
   {
      
      public var loadBar:MovieClip;
      
      public var url_snubbyLand:URLRequest;
      
      public var url_music:URLRequest;
      
      public var url_sponsor:URLRequest;
      
      public var perTotal:uint;
      
      public var perLoaded:uint;
      
      public var pressedSpace:Boolean;
      
      public var atZeroCounter:Number;
      
      public var atZeroCounter_total:Number;
      
      public var contextMenuItem1:ContextMenuItem;
      
      public var contextMenuItem2:ContextMenuItem;
      
      public var contextMenuItem3:ContextMenuItem;
      
      public var myContextMenu:ContextMenu;
      
      public function preloader_1()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      public function runPreloader(param1:Event) : *
      {
         this.perTotal = loaderInfo.bytesTotal;
         this.perLoaded = Math.floor(loaderInfo.bytesLoaded / this.perTotal * 100);
         if(this.perLoaded > 0)
         {
            this.loadBar.loadText.text = this.perLoaded + "%";
         }
         else
         {
            this.loadBar.loadText.text = "0%";
            ++this.atZeroCounter;
         }
         if(this.perLoaded >= 100 || this.atZeroCounter >= this.atZeroCounter_total)
         {
            removeEventListener(Event.ENTER_FRAME,this.runPreloader);
            this.loadBar.gotoAndStop(2);
            this.loadBar.playGameButton.gotoAndStop(1);
            this.loadBar.playGameButton.buttonMode = true;
            stage.addEventListener(KeyboardEvent.KEY_DOWN,this.keyDownFunc);
            stage.addEventListener(KeyboardEvent.KEY_UP,this.keyUpFunc);
            this.loadBar.playGameButton.addEventListener(MouseEvent.CLICK,this.clickButton);
            this.loadBar.playGameButton.addEventListener(MouseEvent.MOUSE_OVER,this.hoverButton);
            this.loadBar.playGameButton.addEventListener(MouseEvent.MOUSE_OUT,this.leaveButton);
         }
      }
      
      public function clickButton(param1:MouseEvent) : *
      {
         if(param1.currentTarget == this.loadBar.playGameButton)
         {
            this.startGame();
         }
      }
      
      public function hoverButton(param1:MouseEvent) : *
      {
         if(param1.currentTarget == this.loadBar.playGameButton)
         {
            this.loadBar.playGameButton.gotoAndStop(2);
         }
      }
      
      public function leaveButton(param1:MouseEvent) : *
      {
         if(param1.currentTarget == this.loadBar.playGameButton)
         {
            this.loadBar.playGameButton.gotoAndStop(1);
         }
      }
      
      public function keyDownFunc(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 32)
         {
            this.pressedSpace = true;
            if(this.pressedSpace && this.perLoaded == 100)
            {
               this.startGame();
            }
         }
      }
      
      public function keyUpFunc(param1:KeyboardEvent) : void
      {
         this.pressedSpace = false;
      }
      
      public function startGame() : void
      {
         stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.keyDownFunc);
         stage.removeEventListener(KeyboardEvent.KEY_UP,this.keyUpFunc);
         this.loadBar.playGameButton.removeEventListener(MouseEvent.CLICK,this.clickButton);
         this.loadBar.playGameButton.removeEventListener(MouseEvent.MOUSE_OVER,this.hoverButton);
         this.loadBar.playGameButton.removeEventListener(MouseEvent.MOUSE_OUT,this.leaveButton);
         MovieClip(this).gotoAndStop("intro");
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
      
      public function goUrl(param1:URLRequest) : void
      {
         navigateToURL(param1,"_blank");
      }
      
      internal function frame1() : *
      {
         MovieClip(root).gotoAndStop(1);
         MovieClip(this).gotoAndStop(1);
         this.url_snubbyLand = new URLRequest("http://snubbyland.com");
         this.url_music = new URLRequest("https://snayk.bandcamp.com/album/gore-wing");
         this.url_sponsor = new URLRequest("http://addictinggames.com");
         addEventListener(Event.ENTER_FRAME,this.runPreloader);
         this.pressedSpace = false;
         this.atZeroCounter = 0;
         this.atZeroCounter_total = 30 * 30;
         this.loadBar.gotoAndStop(1);
         stage.focus = this.loadBar;
         stage.focus = null;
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
      }
   }
}


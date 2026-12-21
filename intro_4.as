package TWHG3_AG_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol24")]
   public dynamic class intro_4 extends MovieClip
   {
      
      public var AddictingGamesStinger:MovieClip;
      
      public function intro_4()
      {
         super();
         addFrameScript(16,this.frame17);
      }
      
      internal function frame17() : *
      {
         stop();
         MovieClip(root).gotoAndStop("game");
      }
   }
}


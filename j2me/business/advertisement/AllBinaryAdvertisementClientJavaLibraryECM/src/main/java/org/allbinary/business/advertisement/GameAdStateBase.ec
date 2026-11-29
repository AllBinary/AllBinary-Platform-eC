/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.business.advertisement
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AdConfiguration"
import "Advertisements"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "GameState"
import "GameType"

public class GameAdStateBase : JObject
{
public:
   AdConfiguration adConfigurationP;
   Advertisements advertisementsP;
   bool okayToShowAdsP;

   void jfields_GameAdStateBase()
   {
    this.advertisementsP = (Advertisements { }).jinit_Advertisements_0();
   }
   GameAdStateBase jinit_GameAdStateBase_1(AdConfiguration adConfiguration)
   {
      jinit_JObject_0();
      jfields_GameAdStateBase();
      {
        this.adConfigurationP = adConfiguration;
      }
      return this;
   }
   virtual void initViewArray(JObject * viewArray)
   {
   }
   virtual void onStart(JObject anyType)
   {
        this.init();
   }
   virtual void init()
   {
   }
   virtual bool isShowingAtLocation(int location)
   {
        return false;
   }
   virtual bool isShowingAt()
   {
        return false;
   }
   virtual void show()
   {
   }
   virtual void hide()
   {
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp1;
        jtemp1 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp1.PERFORMANCE_MESSAGE, this);
   }
   virtual void processAdState(GameState gameState, GameType gameType)
   {
   }
   virtual void processPageAdState()
   {
   }
   virtual void playingAdState()
   {
   }
   virtual void playingAdStateWH(int width, int height)
   {
   }
   virtual void notPlayingAdState()
   {
   }
   virtual void setGameIsReady(bool gameIsReady)
   {
   }
   virtual bool isGameIsReady()
   {
        return false;
   }
   virtual Advertisements getAdvertisements()
   {
        return this.advertisementsP;
   }
   virtual AdConfiguration getAdConfiguration()
   {
        return this.adConfigurationP;
   }
   virtual bool isOkayToShowPageAd()
   {
        return false;
   }
   virtual void setOkayToShowAds(bool okayToShowAds)
   {
        this.okayToShowAdsP = okayToShowAds;
   }
   virtual bool isOkayToShowAds()
   {
        return this.okayToShowAdsP;
   }
   virtual bool isEnabled()
   {
        return false;
   }
};


void GameAdStateBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}



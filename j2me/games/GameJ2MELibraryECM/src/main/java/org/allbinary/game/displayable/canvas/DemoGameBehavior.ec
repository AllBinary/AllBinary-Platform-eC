/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.displayable.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "AllBinaryGameCanvas"
import "NullPaintable"
import "CommonStrings"
import "GameTypeFactory"
import "AbeClientInformationInterface"

public class DemoGameBehavior : JObject
{
public:
   LogUtil logUtil;

   void jfields_DemoGameBehavior()
   {
    this.logUtil = LogUtil_getInstance();
   }

   DemoGameBehavior jinit_DemoGameBehavior_0()
   {
      jinit_JObject_0();
      jfields_DemoGameBehavior();
      return this;
   }
   virtual void init()
   {
   }
   virtual void pause(AllBinaryGameCanvas allBinaryGameCanvas)
   {
   }
   virtual void unPause(AllBinaryGameCanvas allBinaryGameCanvas)
   {
   }
   virtual void updateTouch(AllBinaryGameCanvas allBinaryGameCanvas)
   {
   }
   virtual void updateScreenButtonPaintable(AllBinaryGameCanvas allBinaryGameCanvas)
   {
        allBinaryGameCanvas.setTouchPaintableP(NullPaintable_getInstance());
   }
   virtual void setGameState(AllBinaryGameCanvas allBinaryGameCanvas)
   {
   }
   virtual void removeAllGameKeyInputListeners(AllBinaryGameCanvas allBinaryGameCanvas)
   {
   }
   virtual void updateEndGameProcessor(AllBinaryGameCanvas allBinaryGameCanvas)
   {
   }
   virtual void buildGame(AllBinaryGameCanvas allBinaryGameCanvas)
   {
   }
   virtual void run(AllBinaryGameCanvas allBinaryGameCanvas)
   {
      GameTypeFactory jtemp1;
        CommonStrings commonStrings;
        commonStrings = CommonStrings_getInstance();
        jtemp1 = GameTypeFactory_getInstance();
        this.logUtil.putF(jtemp1.BOT.toString(), this, commonStrings.RUN);
   }
   virtual void setHighScore(JObject abeClientInformation, AllBinaryGameCanvas allBinaryGameCanvas, JString name, int64 score, bool autoSubmit, bool isLast)
   {
   }
};

DemoGameBehavior DemoGameBehavior_instance;

void DemoGameBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DemoGameBehavior_instance = (DemoGameBehavior { }).jinit_DemoGameBehavior_0();
}

DemoGameBehavior DemoGameBehavior_getInstance()
{
        return (DemoGameBehavior_jclinit(), DemoGameBehavior_instance);
}



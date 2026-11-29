/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.midlet
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameMidlet"
import "ClientInformationFactory"
import "ABHashtable"
import "NullGameCanvasRunnable"
import "GameCanvasRunnableInterface"
import "AllBinaryGameLayerManager"
import "ProgressCanvasFactory"
import "ProgressCanvas"
import "PrimaryThreadPool"
import "DemoRunnable"
import "StdUtil"
import "CreateGameRunnable"

public class DemoGameMidlet : GameMidlet
{
public:
   DemoGameMidlet jinit_DemoGameMidlet_1(ClientInformationFactory clientInformationFactory)
   {
      {
        jinit_GameMidlet_1(clientInformationFactory);
      }
      return this;
   }
   virtual bool isContinue()
   {
        ABHashtable hashtable;
        hashtable = this.getStartStateHashtable();
        if (hashtable != null && hashtable.size() > 0) {
            return true;
        } else {
            return false;
        }
   }
   virtual int getHighestLevel()
   {
        return 1;
   }
   virtual JObject createDemoGameCanvasRunnableInterface()
   {
        this.logUtil.putF(this.commonStrings.NOT_IMPLEMENTED, this, this.commonStrings.CREATE);
        return (NullGameCanvasRunnable_jclinit(), NullGameCanvasRunnable_NULL_GAME_CANVAS_RUNNABLE);
   }
   virtual JObject createGameCanvasRunnable(AllBinaryGameLayerManager allBinaryGameLayerManager)
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual JObject createGameCanvasRunnableInterface()
   {
        return this.createGameCanvasRunnable(this.createGameLayerManager());
   }
   virtual void demoSetup()
   {
   }
   virtual void postDemoSetup()
   {
   }
   virtual void setDemo()
   {
      ThreadPool jtemp1;
        ProgressCanvas progressCanvas;
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("setDemo"));
        progressCanvas = ProgressCanvasFactory_getInstance();
        progressCanvas.start();
        jtemp1 = PrimaryThreadPool_getInstance();
        jtemp1.runTask((DemoRunnable { }).jinit_DemoRunnable_1(this));
   }
   virtual void createGame()
   {
      StdUtil jtemp2;
      ThreadPool jtemp3;
        JString CREATE_GAME;
        ProgressCanvas progressCanvas;
        ABHashtable hashtable;
        CREATE_GAME = JR_lit("createGame");
        this.logUtil.putF(this.commonStrings.START, this, CREATE_GAME);
        progressCanvas = ProgressCanvasFactory_getInstance();
        progressCanvas.start();
        hashtable = this.getStartStateHashtable();
        jtemp2 = StdUtil_getInstance();
        this.setStartStateHashtable(jtemp2.NULL_TABLE);
        jtemp3 = PrimaryThreadPool_getInstance();
        jtemp3.runTask((CreateGameRunnable { }).jinit_CreateGameRunnable_2(this, hashtable));
        this.logUtil.putF(this.commonStrings.END, this, CREATE_GAME);
   }
   virtual bool isReady()
   {
        return true;
   }
};


void DemoGameMidlet_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}



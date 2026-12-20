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
// package org.allbinary.game.displayable.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameCanvasRunnableInterface"
import "GameStateFactory"
import "StringUtil"
import "CommandListener"
import "StdUtil"
import "ABHashtable"
import "GameState"
import "LcduiItem"
import "Graphics"

public class NullGameCanvasRunnable : JObject
{
public:
   GameStateFactory gameStateFactory;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GameCanvasRunnableInterface") || !strcmp(jname, "RunnableInterface") || !strcmp(jname, "PaintableInterface") || !strcmp(jname, "ItemStateListener") || !strcmp(jname, "GameStateCompositeInterface") || !strcmp(jname, "Runnable") || JObject::jimplements(jname);
   }

   void jfields_NullGameCanvasRunnable()
   {
    this.gameStateFactory = GameStateFactory_getInstance();
   }

   NullGameCanvasRunnable jinit_NullGameCanvasRunnable_0()
   {
      jinit_JObject_0();
      jfields_NullGameCanvasRunnable();
      return this;
   }
   virtual JString getTitle()
   {
      StringUtil jtemp1;
        jtemp1 = StringUtil_getInstance();
        return jtemp1.EMPTY_STRING;
   }
   virtual bool isInitialized()
   {
        return false;
   }
   virtual bool isPaused()
   {
        return false;
   }
   virtual void unPause()
   {
   }
   virtual void pause()
   {
   }
   virtual bool isHighScoreSubmitted()
   {
        return false;
   }
   virtual void setHighScoreSubmitted(bool highScoreSubmitted)
   {
   }
   virtual void processGameOver()
   {
   }
   virtual bool isGameOver()
   {
        return false;
   }
   virtual void initCommands(JObject cmdListener)
   {
   }
   virtual ABHashtable getCurrentStateHashtable()
   {
      StdUtil jtemp2;
        jtemp2 = StdUtil_getInstance();
        return jtemp2.NULL_TABLE;
   }
   virtual ABHashtable getLoadStateHashtable()
   {
      StdUtil jtemp3;
        jtemp3 = StdUtil_getInstance();
        return jtemp3.NULL_TABLE;
   }
   virtual void setLoadStateHashtable(ABHashtable hashtable)
   {
   }
   virtual int getType()
   {
        return -1;
   }
   virtual void setGameState(GameState gameState)
   {
   }
   virtual GameState getGameState()
   {
        return this.gameStateFactory.NO_GAME_STATE;
   }
   virtual void itemStateChanged_1_LcduiItem(LcduiItem item)
   {
   }
   virtual void paint(Graphics graphics)
   {
   }
   virtual void paintThreed(Graphics graphics)
   {
   }
   virtual bool isRunning()
   {
        return false;
   }
   virtual void setRunning(bool isRunning)
   {
   }
   virtual void setThread(Thread thread)
   {
   }
   virtual void run()
   {
   }
};

NullGameCanvasRunnable NullGameCanvasRunnable_NULL_GAME_CANVAS_RUNNABLE;

void NullGameCanvasRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullGameCanvasRunnable_NULL_GAME_CANVAS_RUNNABLE = (NullGameCanvasRunnable { }).jinit_NullGameCanvasRunnable_0();
}



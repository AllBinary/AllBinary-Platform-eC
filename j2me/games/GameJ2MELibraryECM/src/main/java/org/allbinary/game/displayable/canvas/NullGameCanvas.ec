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
// package org.allbinary.game.displayable.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryGameCanvas"
import "AllBinaryGameLayerManager"
import "LogUtil"
import "CommonStrings"
import "NullUtil"
import "NullCommandListener"
import "NoHighScoresFactory"
import "BasicBuildGameInitializerFactory"
import "CommandListener"
import "Graphics"

public class NullGameCanvas : AllBinaryGameCanvas
{
public:
   bool runningNull;

   void jfields_NullGameCanvas()
   {
    this.runningNull = true;
   }
   NullGameCanvas jinit_NullGameCanvas_1(AllBinaryGameLayerManager gameLayerManager)
   {
      {
        jinit_AllBinaryGameCanvas_5((NullCommandListener_jclinit(), NullCommandListener_NULL_COMMAND_LISTENER), gameLayerManager, NoHighScoresFactory_getInstance(), (BasicBuildGameInitializerFactory_jclinit(), BasicBuildGameInitializerFactory_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY), false);
        jfields_NullGameCanvas();
        AllBinaryGameCanvas::setWait(1200);
      }
      return this;
   }
   virtual bool isGameOver()
   {
        return false;
   }
   virtual void setRunning(bool running)
   {
        this.runningNull = running;
   }
   virtual bool isRunning()
   {
        return this.runningNull;
   }
   virtual void pause()
   {
        this.setPaused(true);
   }
   virtual void unPause()
   {
        this.setPaused(false);
   }
   virtual void initCommands(JObject cmdListener)
   {
        this.removeAllCommands();
        this.setCommandListener_1_CommandListener(cmdListener);
   }
   virtual void buildGameInit(bool isProgress)
   {
   }
   virtual void draw(Graphics graphics)
   {
   }
   virtual void run()
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            this.logUtil.putF(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
            this.logUtil.putF(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual int getType()
   {
        return NullGameCanvas_TYPE;
   }
};

JObject NullGameCanvas_instance;
JString NullGameCanvas_NO_GAME;
int NullGameCanvas_TYPE = 1;

void NullGameCanvas_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp4;
   if (jdone) return;
   jdone = true;
   jtemp4 = NullUtil_getInstance();
    
   NullGameCanvas_instance = jtemp4.NULL_OBJECT;
   
   NullGameCanvas_NO_GAME = JR_lit("No Background Game");
}

NullGameCanvas NullGameCanvas_createNull()
{
      LogUtil jtemp1;
      CommonStrings jtemp2;
      CommonStrings jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            { NullGameCanvas jreturnValue = (NullGameCanvas { }).jinit_NullGameCanvas_1(AllBinaryGameLayerManager_getNullInstance()); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = CommonStrings_getInstance();
            jtemp3 = CommonStrings_getInstance();
            jtemp1 = LogUtil_getInstance();
            jtemp1.put(jtemp2.EXCEPTION, JR_lit("NullGameCanvas"), jtemp3.GET_INSTANCE, e);
            JR_throw((RuntimeException { }).jinit_RuntimeException_0());
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
}

NullGameCanvas NullGameCanvas_getInstance()
{
      NullUtil jtemp5;
        jtemp5 = NullUtil_getInstance();
        if ((NullGameCanvas_jclinit(), NullGameCanvas_instance) == jtemp5.NULL_OBJECT) {
            NullGameCanvas_instance = NullGameCanvas_createNull();
        }
        return ((NullGameCanvas)((NullGameCanvas_jclinit(), NullGameCanvas_instance)));
}

NullGameCanvas NullGameCanvas_createCanvas(AllBinaryGameLayerManager gameLayerManager)
{
        NullGameCanvas nullGameCanvas;
        nullGameCanvas = (NullGameCanvas { }).jinit_NullGameCanvas_1(gameLayerManager);
        nullGameCanvas.setInitialized(true);
        nullGameCanvas.setTitle_1_String((NullGameCanvas_jclinit(), NullGameCanvas_NO_GAME));
        return nullGameCanvas;
}



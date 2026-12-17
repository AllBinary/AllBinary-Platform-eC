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
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Processor"
import "GameInputProcessorInterface"
import "PlayerGameInputCompositeInterface"
import "LogUtil"
import "AllBinaryGameCanvas"
import "PreGameSelectorPaintable"
import "TimeDelayHelper"
import "GameState"
import "PlayerGameInput"
import "ABRunnable"
import "SecondaryPlayerQueueFactory"
import "SelectSound"
import "GameKeyEventHandler"
import "CommonStrings"
import "GameInputProcessorComposite"
import "GameKeyEventUtil"
import "Canvas"
import "LockedUtil"
import "LockedFeatureNotificationUtil"
import "ThreadObjectUtil"
import "BasicArrayList"
import "AllBinaryLayerManager"

public class PreGameSelectionGameInputProcessor : Processor
{
public:
   LogUtil logUtil;
   AllBinaryGameCanvas gameCanvas;
   PreGameSelectorPaintable preGameSelectorPaintable;
   TimeDelayHelper inputTimeHelper;
   GameState nextGameState;
   PlayerGameInput playerGameInput;
   int lockedIndex;
   ABRunnable abRunnable;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GameInputProcessorInterface") || !strcmp(jname, "PlayerGameInputCompositeInterface") || !strcmp(jname, "GameInputInterface") || !strcmp(jname, "NamedInterface") || Processor::jimplements(jname);
   }

   void jfields_PreGameSelectionGameInputProcessor()
   {
    this.logUtil = LogUtil_getInstance();
    this.inputTimeHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(650);
    this.abRunnable = (PreGameSelectionGameInputProcessor_PreGameSelectionRunnable { jouter_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable = this }).jinit_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable_1(this);
   }
   PreGameSelectionGameInputProcessor jinit_PreGameSelectionGameInputProcessor_4(AllBinaryGameCanvas gameCanvas, PreGameSelectorPaintable preGameSelectorPaintable, GameState nextGameState, int lockedIndex)
   {
      jinit_Processor_0();
      jfields_PreGameSelectionGameInputProcessor();
      {
        this.gameCanvas = gameCanvas;
        this.preGameSelectorPaintable = preGameSelectorPaintable;
        this.nextGameState = nextGameState;
        this.playerGameInput = (GameInputProcessorComposite { }).jinit_GameInputProcessorComposite_2(JR_lit("Pre Game Selection"), this);
        this.lockedIndex = lockedIndex;
      }
      return this;
   }
   virtual void process()
   {
      PlayerGameInput jtemp3;
        jtemp3 = this.getPlayerGameInput();
        jtemp3.update();
   }
   virtual void onInput(BasicArrayList list)
   {
      PreGameScrollSelectionForm jtemp4;
      LockedUtil jtemp5;
      LockedFeatureNotificationUtil jtemp6;
      ThreadObjectUtil jtemp7;
      PlayerQueue jtemp8;
      PreGameScrollSelectionForm jtemp9;
      PreGameSelectorPaintable jtemp10;
        int size;
        size = list.size();
        { int index; for (index = 0; index < size; index++) {
            JObject anyType;
            int key;
            anyType = list.get_(index);
            key = GameKeyEventUtil_getKey(anyType);
            if (key == (Canvas_jclinit(), Canvas_LEFT) || key == (Canvas_jclinit(), Canvas_RIGHT) || key == (Canvas_jclinit(), Canvas_UP) || key == (Canvas_jclinit(), Canvas_DOWN)) {
                if (this.inputTimeHelper.isTimeTNT()) {
                    jtemp8 = SecondaryPlayerQueueFactory_getInstance();
                    jtemp8.add(SelectSound_getInstance());
                    jtemp10 = this.getPreGameSelectorPaintable();
                    jtemp9 = jtemp10.getPreGameSelectionForm();
                    jtemp9.processInputKey(key);
                    break;
                }
            } else if (key == (Canvas_jclinit(), Canvas_KEY_NUM0)) {
                int selectedIndex;
                jtemp4 = this.preGameSelectorPaintable.getPreGameSelectionForm();
                selectedIndex = jtemp4.getSelectedIndex();
                jtemp5 = LockedUtil_getInstance();
                if (selectedIndex < this.lockedIndex || !jtemp5.isLocked()) {
                    if (!this.abRunnable.isRunning()) {
                        this.abRunnable.setRunning(true);
                        jtemp7 = ThreadObjectUtil_getInstance();
                        jtemp7.processThread(this.abRunnable);
                    }
                    break;
                } else {
                    jtemp6 = LockedFeatureNotificationUtil_getInstance();
                    jtemp6.fire();
                }
            }
        } }
        list.clear();
   }
   virtual PreGameSelectorPaintable getPreGameSelectorPaintable()
   {
        return this.preGameSelectorPaintable;
   }
   virtual void processInput(AllBinaryLayerManager layerManager)
   {
   }
   virtual void initInputProcessors()
   {
   }
   virtual JString getName()
   {
        return this.toString();
   }
   virtual PlayerGameInput getPlayerGameInput()
   {
        return this.playerGameInput;
   }
};


void PreGameSelectionGameInputProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

public class PreGameSelectionGameInputProcessor_PreGameSelectionRunnable : ABRunnable
{
public:
   PreGameSelectionGameInputProcessor inputProcessor;
   PreGameSelectionGameInputProcessor jouter_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable;
   PreGameSelectionGameInputProcessor_PreGameSelectionRunnable jinit_PreGameSelectionGameInputProcessor_PreGameSelectionRunnable_1(PreGameSelectionGameInputProcessor inputProcessor)
   {
      jinit_ABRunnable_0();
      {
            this.inputProcessor = inputProcessor;
      }
      return this;
   }
   virtual void run()
   {
      PlayerQueue jtemp1;
      GameKeyEventHandler jtemp2;
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                this.setRunning(true);
                jtemp1 = SecondaryPlayerQueueFactory_getInstance();
                jtemp1.add(SelectSound_getInstance());
                this.inputProcessor.gameCanvas.setGameState(this.inputProcessor.nextGameState);
                jtemp2 = GameKeyEventHandler_getInstance();
                jtemp2.removeListener(this.inputProcessor.getPlayerGameInput());
                this.setRunning(false);
                JR_pop(&jtry1);
                } else {
                Throwable jcaught1 = jtry1.exception;
                if (JR_isA(jcaught1, class(Exception))) {
                Exception e = (Exception)jcaught1;
                LogUtil logUtil;
                CommonStrings commonStrings;
                this.setRunning(false);
                logUtil = LogUtil_getInstance();
                commonStrings = CommonStrings_getInstance();
                logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
                }
                else jrethrow1 = jcaught1;
                }
                if (jrethrow1 != null) JR_throw(jrethrow1);
            }
   }
};


void PreGameSelectionGameInputProcessor_PreGameSelectionRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}



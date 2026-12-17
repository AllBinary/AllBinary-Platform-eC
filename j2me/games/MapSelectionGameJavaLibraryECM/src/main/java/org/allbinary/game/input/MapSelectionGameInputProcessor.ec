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
import "MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface"
import "PreGameSelectorPaintable"
import "TimeDelayHelper"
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

public class MapSelectionGameInputProcessor : Processor
{
public:
   LogUtil logUtil;
   AllBinaryGameCanvas gameCanvas;
   JObject raceTrackGeographicMapInterfaceFactoryInterface;
   PreGameSelectorPaintable preGameSelectorPaintable;
   TimeDelayHelper inputTimeHelper;
   PlayerGameInput playerGameInput;
   int lockedIndex;
   ABRunnable abRunnable;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GameInputProcessorInterface") || !strcmp(jname, "PlayerGameInputCompositeInterface") || !strcmp(jname, "GameInputInterface") || !strcmp(jname, "NamedInterface") || Processor::jimplements(jname);
   }

   void jfields_MapSelectionGameInputProcessor()
   {
    this.logUtil = LogUtil_getInstance();
    this.inputTimeHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(650);
    this.abRunnable = (MapSelectionGameInputProcessor_MapSelectionRunnable { jouter_MapSelectionGameInputProcessor_MapSelectionRunnable = this }).jinit_MapSelectionGameInputProcessor_MapSelectionRunnable_1(this);
   }
   MapSelectionGameInputProcessor jinit_MapSelectionGameInputProcessor_4(AllBinaryGameCanvas gameCanvas, JObject raceTrackGeographicMapInterfaceFactoryInterface, PreGameSelectorPaintable mapSelectorPaintable, int lockedIndex)
   {
      jinit_Processor_0();
      jfields_MapSelectionGameInputProcessor();
      {
        this.gameCanvas = gameCanvas;
        this.raceTrackGeographicMapInterfaceFactoryInterface = raceTrackGeographicMapInterfaceFactoryInterface;
        this.preGameSelectorPaintable = mapSelectorPaintable;
        this.playerGameInput = (GameInputProcessorComposite { }).jinit_GameInputProcessorComposite_2(JR_lit("Map Selection"), this);
        this.lockedIndex = lockedIndex;
      }
      return this;
   }
   virtual void process()
   {
      PlayerGameInput jtemp6;
        jtemp6 = this.getPlayerGameInput();
        jtemp6.update();
   }
   virtual void onInput(BasicArrayList list)
   {
      PreGameScrollSelectionForm jtemp7;
      LockedUtil jtemp8;
      LockedFeatureNotificationUtil jtemp9;
      ThreadObjectUtil jtemp10;
      PlayerQueue jtemp11;
      PreGameScrollSelectionForm jtemp12;
        int size;
        size = list.size();
        { int index; for (index = 0; index < size; index++) {
            JObject anyType;
            int key;
            anyType = list.get_(index);
            key = GameKeyEventUtil_getKey(anyType);
            if (key == (Canvas_jclinit(), Canvas_LEFT) || key == (Canvas_jclinit(), Canvas_RIGHT) || key == (Canvas_jclinit(), Canvas_UP) || key == (Canvas_jclinit(), Canvas_DOWN)) {
                if (this.inputTimeHelper.isTimeTNT()) {
                    jtemp11 = SecondaryPlayerQueueFactory_getInstance();
                    jtemp11.add(SelectSound_getInstance());
                    jtemp12 = this.preGameSelectorPaintable.getPreGameSelectionForm();
                    jtemp12.processInputKey(key);
                    break;
                }
            } else if (key == (Canvas_jclinit(), Canvas_KEY_NUM0)) {
                int selectedIndex;
                jtemp7 = this.preGameSelectorPaintable.getPreGameSelectionForm();
                selectedIndex = jtemp7.getSelectedIndex();
                jtemp8 = LockedUtil_getInstance();
                if (selectedIndex < this.lockedIndex || !jtemp8.isLocked()) {
                    if (!this.abRunnable.isRunning()) {
                        this.abRunnable.setRunning(true);
                        jtemp10 = ThreadObjectUtil_getInstance();
                        jtemp10.processThread(this.abRunnable);
                    }
                    break;
                } else {
                    jtemp9 = LockedFeatureNotificationUtil_getInstance();
                    jtemp9.fire();
                }
            }
            list.clear();
        } }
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


void MapSelectionGameInputProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

public class MapSelectionGameInputProcessor_MapSelectionRunnable : ABRunnable
{
public:
   MapSelectionGameInputProcessor inputProcessor;
   MapSelectionGameInputProcessor jouter_MapSelectionGameInputProcessor_MapSelectionRunnable;
   MapSelectionGameInputProcessor_MapSelectionRunnable jinit_MapSelectionGameInputProcessor_MapSelectionRunnable_1(MapSelectionGameInputProcessor inputProcessor)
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
      PreGameScrollSelectionForm jtemp2;
      GameInfo jtemp3;
      AllBinaryGameLayerManager jtemp4;
      GameKeyEventHandler jtemp5;
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                int track;
                int wave;
                this.setRunning(true);
                jtemp1 = SecondaryPlayerQueueFactory_getInstance();
                jtemp1.add(SelectSound_getInstance());
                jtemp2 = this.inputProcessor.preGameSelectorPaintable.getPreGameSelectionForm();
                track = jtemp2.getSelectedIndex() + 1;
                wave = ((int (*)(void *, int))JR_method(this.inputProcessor.raceTrackGeographicMapInterfaceFactoryInterface, "getFirstWaveWithTrack"))(this.inputProcessor.raceTrackGeographicMapInterfaceFactoryInterface, track);
                jtemp4 = this.inputProcessor.gameCanvas.getLayerManager();
                jtemp3 = jtemp4.getGameInfo();
                jtemp3.setCurrentLevel(wave);
                this.inputProcessor.gameCanvas.buildGameInit(false);
                jtemp5 = GameKeyEventHandler_getInstance();
                jtemp5.removeListener(this.inputProcessor.getPlayerGameInput());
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


void MapSelectionGameInputProcessor_MapSelectionRunnable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}



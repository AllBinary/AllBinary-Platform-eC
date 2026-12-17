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
// package org.allbinary.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AnalogLocationInputProcessor"
import "GameKeyEventSourceInterface"
import "LogUtil"
import "GameInputProcessor"
import "GameKeyFactory"
import "GameKeyEvent"
import "GameKeyEventFactory"
import "CommonStrings"
import "CustomGPoint"
import "AllBinaryLayerManager"
import "AnalogLocationInput"

public class DirectionalAnalogLocationInputProcessor : AnalogLocationInputProcessor
{
public:
   LogUtil logUtil;
   GameInputProcessor * inputProcessorArray;
   GameKeyFactory gameKeyFactory;
   GameKeyEvent leftGameKeyEvent;
   GameKeyEvent rightGameKeyEvent;
   GameKeyEvent upGameKeyEvent;
   GameKeyEvent downGameKeyEvent;
   GameKeyEvent leftTriggerGameKeyEvent;
   GameKeyEvent rightTriggerGameKeyEvent;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GameKeyEventSourceInterface") || AnalogLocationInputProcessor::jimplements(jname);
   }

   void jfields_DirectionalAnalogLocationInputProcessor()
   {
    this.logUtil = LogUtil_getInstance();
    this.gameKeyFactory = GameKeyFactory_getInstance();
    this.leftGameKeyEvent = (GameKeyEvent_jclinit(), GameKeyEvent_NONE);
    this.rightGameKeyEvent = (GameKeyEvent_jclinit(), GameKeyEvent_NONE);
    this.upGameKeyEvent = (GameKeyEvent_jclinit(), GameKeyEvent_NONE);
    this.downGameKeyEvent = (GameKeyEvent_jclinit(), GameKeyEvent_NONE);
    this.leftTriggerGameKeyEvent = (GameKeyEvent_jclinit(), GameKeyEvent_NONE);
    this.rightTriggerGameKeyEvent = (GameKeyEvent_jclinit(), GameKeyEvent_NONE);
   }
   DirectionalAnalogLocationInputProcessor jinit_DirectionalAnalogLocationInputProcessor_1(GameInputProcessor * inputProcessorArray)
   {
      GameKeyEventFactory jtemp1;
      GameKeyEventFactory jtemp2;
      GameKeyEventFactory jtemp3;
      GameKeyEventFactory jtemp4;
      GameKeyEventFactory jtemp5;
      GameKeyEventFactory jtemp6;
      jinit_AnalogLocationInputProcessor_0();
      jfields_DirectionalAnalogLocationInputProcessor();
      {
        this.inputProcessorArray = inputProcessorArray;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp1 = GameKeyEventFactory_getInstance();
            this.leftGameKeyEvent = jtemp1.getInstanceForInput(this, this.gameKeyFactory.LEFT);
            jtemp2 = GameKeyEventFactory_getInstance();
            this.rightGameKeyEvent = jtemp2.getInstanceForInput(this, this.gameKeyFactory.RIGHT);
            jtemp3 = GameKeyEventFactory_getInstance();
            this.upGameKeyEvent = jtemp3.getInstanceForInput(this, this.gameKeyFactory.UP);
            jtemp4 = GameKeyEventFactory_getInstance();
            this.downGameKeyEvent = jtemp4.getInstanceForInput(this, this.gameKeyFactory.DOWN);
            jtemp5 = GameKeyEventFactory_getInstance();
            this.leftTriggerGameKeyEvent = jtemp5.getInstanceForInput(this, this.gameKeyFactory.KEY_NUM0);
            jtemp6 = GameKeyEventFactory_getInstance();
            this.rightTriggerGameKeyEvent = jtemp6.getInstanceForInput(this, this.gameKeyFactory.KEY_NUM5);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   virtual void process(AllBinaryLayerManager allbinaryLayerManager, AnalogLocationInput analogLocationInput)
   {
      GameInputProcessor jtemp7;
      GameInputProcessor jtemp8;
      GameInputProcessor jtemp9;
      GameInputProcessor jtemp10;
      GameInputProcessor jtemp11;
      GameInputProcessor jtemp12;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            CustomGPoint customGPoint;
            int x;
            int y;
            int leftTrigger;
            int rightTrigger;
            customGPoint = null;
            customGPoint = analogLocationInput.getCustomGPoint();
            x = customGPoint.getX();
            y = customGPoint.getY();
            leftTrigger = analogLocationInput.getLeftTrigger();
            rightTrigger = analogLocationInput.getRightTrigger();
            if (x < 0) {
                jtemp8 = this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), this.leftGameKeyEvent.getKey())];
                jtemp8.processAnalog(allbinaryLayerManager, this.leftGameKeyEvent, x);
            } else if (x > 0) {
                jtemp7 = this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), this.rightGameKeyEvent.getKey())];
                jtemp7.processAnalog(allbinaryLayerManager, this.rightGameKeyEvent, x);
            }
            if (y < 0) {
                jtemp10 = this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), this.downGameKeyEvent.getKey())];
                jtemp10.processAnalog(allbinaryLayerManager, this.downGameKeyEvent, y);
            } else if (y > 0) {
                jtemp9 = this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), this.upGameKeyEvent.getKey())];
                jtemp9.processAnalog(allbinaryLayerManager, this.upGameKeyEvent, y);
            }
            if (leftTrigger > 0) {
                jtemp11 = this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), this.leftTriggerGameKeyEvent.getKey())];
                jtemp11.processAnalog(allbinaryLayerManager, this.leftTriggerGameKeyEvent, leftTrigger);
            }
            if (rightTrigger > 0) {
                jtemp12 = this.inputProcessorArray[JR_index((void *)(this.inputProcessorArray), this.rightTriggerGameKeyEvent.getKey())];
                jtemp12.processAnalog(allbinaryLayerManager, this.rightTriggerGameKeyEvent, rightTrigger);
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(JR_lit("Unable to process analog input"), this, commonStrings.PROCESS, e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual int getSourceId()
   {
        return 0;
   }
};


void DirectionalAnalogLocationInputProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


